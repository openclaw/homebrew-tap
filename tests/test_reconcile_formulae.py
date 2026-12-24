from __future__ import annotations

import contextlib
import hashlib
import importlib.util
import json
import io
import os
import pathlib
import sys
import tempfile
import unittest
from unittest import mock


ROOT = pathlib.Path(__file__).resolve().parents[1]
SCRIPT = ROOT / ".github" / "scripts" / "reconcile_formulae.py"
SPEC = importlib.util.spec_from_file_location("reconcile_formulae", SCRIPT)
assert SPEC and SPEC.loader
reconcile_formulae = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = reconcile_formulae
SPEC.loader.exec_module(reconcile_formulae)


def formula_text(version: str = "1.2.3") -> str:
    return f'''class Example < Formula
  desc "Example"
  homepage "https://github.com/openclaw/example"
  version "{version}"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/example/releases/download/v{version}/example_v{version}_darwin_arm64.tar.gz"
      sha256 "{'a' * 64}"
    else
      url "https://github.com/openclaw/example/releases/download/v{version}/example_v{version}_darwin_amd64.tar.gz"
      sha256 "{'b' * 64}"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/example/releases/download/v{version}/example_v{version}_linux_arm64.tar.gz"
      sha256 "{'c' * 64}"
    else
      url "https://github.com/openclaw/example/releases/download/v{version}/example_v{version}_linux_amd64.tar.gz"
      sha256 "{'d' * 64}"
    end
  end
end
'''


class ReconcileFormulaeTest(unittest.TestCase):
    def test_autoreview_source_update_preserves_install_test_and_caveats(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            (root / "Formula").mkdir()
            path = root / "Formula" / "autoreview.rb"
            path.write_text((ROOT / "Formula" / "autoreview.rb").read_text())
            previous = pathlib.Path.cwd()
            try:
                os.chdir(root)
                # Repeat against the advanced formula, as the next scheduled update would.
                for _ in range(2):
                    original = path.read_text()
                    info = reconcile_formulae.parse_formula(path)
                    self.assertEqual(info.repository, "openclaw/agent-skills")
                    self.assertEqual(info.update_options, (
                        "--artifact-url",
                        "https://github.com/openclaw/agent-skills/releases/download/{tag}/source-{version}.tar.gz",
                    ))
                    pairs = list(reconcile_formulae.update_formula.formula_text.iter_url_sha_pairs(original))
                    self.assertEqual(len(pairs), 1)
                    pair = pairs[0]
                    newer = f"v{info.current_version.major}.{info.current_version.minor + 1}.0"
                    url = f"https://github.com/{info.repository}/releases/download/{newer}/source-{newer[1:]}.tar.gz"
                    digest = hashlib.sha256(url.encode()).hexdigest()
                    self.assertNotEqual(pair.sha, digest)
                    with mock.patch.object(reconcile_formulae.update_formula, "sha256", return_value=digest) as download:
                        self.assertEqual(reconcile_formulae.update_formula.main([
                            "--formula", info.name, "--repository", info.repository,
                            "--tag", newer, *info.update_options,
                        ]), 0)
                    download.assert_called_once_with(url)
                    expected = original.replace(pair.url, url).replace(pair.sha, digest)
                    self.assertEqual(path.read_text(), expected)
                    self.assertEqual(reconcile_formulae.parse_formula(path).current_tag, newer)
                    self.assertIn("Digest::SHA256.file(helper).hexdigest", expected)
            finally:
                os.chdir(previous)

    def test_livecheck_skip_preserves_retired_formula_without_release_lookup(self) -> None:
        original = formula_text().replace(
            "  on_macos do\n",
            '  livecheck do\n    skip "CLI retired upstream"\n  end\n\n  on_macos do\n',
        )
        directory, root = self.make_tap(original)
        self.addCleanup(directory.cleanup)
        lookup = mock.Mock(side_effect=AssertionError("retired formula must not query releases"))
        updater = mock.Mock(side_effect=AssertionError("retired formula must not update"))
        summary = reconcile_formulae.reconcile(root, None, False, lookup, updater)
        self.assertEqual(summary.skipped, 1)
        self.assertEqual(summary.failed, 0)
        self.assertEqual((root / "Formula/example.rb").read_text(), original)
        lookup.assert_not_called()
        updater.assert_not_called()

    def test_resource_livecheck_skip_does_not_skip_the_formula(self) -> None:
        text = '  resource "helper" do\n    livecheck do\n      skip "helper retired"\n    end\n  end\n'
        self.assertIsNone(reconcile_formulae.livecheck_skip_reason(text))
        self.assertIsNone(reconcile_formulae.livecheck_skip_reason('  # skip "not a directive"\n'))

    def make_tap(self, text: str = formula_text()) -> tuple[tempfile.TemporaryDirectory[str], pathlib.Path]:
        directory = tempfile.TemporaryDirectory()
        root = pathlib.Path(directory.name)
        (root / "Formula").mkdir()
        (root / "Formula" / "example.rb").write_text(text)
        return directory, root

    def test_reconciles_hyphenated_x64_archives_on_both_platforms(self) -> None:
        text = formula_text()
        for platform in ("darwin", "linux"):
            text = text.replace(platform + "_amd64", platform + "-x64")
            text = text.replace(platform + "_arm64", platform + "-arm64")
        directory, root = self.make_tap(text)
        self.addCleanup(directory.cleanup)
        info = reconcile_formulae.parse_formula(root / "Formula" / "example.rb")
        self.assertIn("example_v{version}_{target}.tar.gz", info.update_options)
        self.assertEqual(info.update_options[-1].split(","), [
            "darwin_amd64=darwin-x64", "darwin_arm64=darwin-arm64",
            "linux_amd64=linux-x64", "linux_arm64=linux-arm64",
        ])

    def test_semver_orders_prereleases_and_ignores_build_metadata(self) -> None:
        stable = reconcile_formulae.parse_semver("v1.2.3")
        prerelease = reconcile_formulae.parse_semver("1.2.3-rc.1")
        newer = reconcile_formulae.parse_semver("1.2.4+build.7")
        self.assertGreater(stable.compare(prerelease), 0)
        self.assertLess(stable.compare(newer), 0)
        self.assertEqual(stable.compare(reconcile_formulae.parse_semver("1.2.3+other")), 0)

    def test_parses_homepage_version_and_custom_artifact_template(self) -> None:
        directory, root = self.make_tap()
        self.addCleanup(directory.cleanup)
        info = reconcile_formulae.parse_formula(root / "Formula" / "example.rb")
        self.assertEqual(info.repository, "openclaw/example")
        self.assertEqual(info.current_tag, "v1.2.3")
        self.assertEqual(
            info.update_options,
            ("--artifact-template", "example_v{version}_{target}.tar.gz"),
        )

    def test_every_checked_in_formula_has_a_reconcilable_release_shape(self) -> None:
        formulae = sorted((ROOT / "Formula").glob("*.rb"))
        self.assertTrue(formulae)
        for path in formulae:
            with self.subTest(formula=path.stem):
                info = reconcile_formulae.parse_formula(path)
                self.assertEqual(info.name, path.stem)
                if not info.update_options:
                    self.assertIsNotNone(reconcile_formulae.update_formula.darwin_pair_release_assets(
                        path.read_text(), info.repository))

    def test_resources_do_not_control_release_inference_or_get_updated(self) -> None:
        resource = (
            '  resource "helper" do\n'
            '    version "0.9.0"\n'
            '    url "https://github.com/openclaw/example/releases/download/v0.9.0/helper_darwin_arm64.tar.gz"\n'
            f'    sha256 "{"f" * 64}"\n'
            '  end\n'
        )
        for nested, comment in ((False, ""), (False, " # helper resource"), (True, ""), (True, " # helper resource")):
            with self.subTest(nested=nested, comment=comment):
                candidate_resource = resource.replace("  end\n", f"  end{comment}\n")
                if nested:
                    block = "".join("  " + line for line in candidate_resource.splitlines(keepends=True))
                    original = formula_text().replace("  on_macos do\n", "  on_macos do\n" + block)
                else:
                    block = candidate_resource
                    original = formula_text().replace("  on_macos do\n", block + "  on_macos do\n")
                directory, root = self.make_tap(original)
                self.addCleanup(directory.cleanup)
                path = root / "Formula/example.rb"
                info = reconcile_formulae.parse_formula(path)
                self.assertEqual(info.current_tag, "v1.2.3")
                self.assertEqual(info.update_options, ("--artifact-template", "example_v{version}_{target}.tar.gz"))

                previous = pathlib.Path.cwd()
                os.chdir(root)
                try:
                    with mock.patch.object(reconcile_formulae.update_formula, "sha256", return_value="e" * 64) as download:
                        self.assertEqual(reconcile_formulae.update_formula.main([
                            "--formula", info.name, "--repository", info.repository,
                            "--tag", "v1.2.4", *info.update_options,
                        ]), 0)
                    self.assertEqual(download.call_count, 4)
                    self.assertTrue(all("/v1.2.4/" in call.args[0] for call in download.call_args_list))
                finally:
                    os.chdir(previous)
                self.assertIn(block, path.read_text())
                self.assertIn('version "1.2.4"', path.read_text())

    def test_ocm_reconciliation_preserves_three_targets_and_installed_binary_policy(self) -> None:
        original = (ROOT / "Formula" / "ocm.rb").read_text()
        info = reconcile_formulae.parse_formula(ROOT / "Formula" / "ocm.rb")
        newer = f"v{info.current_version.major}.{info.current_version.minor + 1}.0"
        targets = ("aarch64-apple-darwin", "x86_64-apple-darwin", "x86_64-unknown-linux-gnu")
        urls = [
            f"https://github.com/openclaw/ocm/releases/download/{newer}/ocm-{target}.tar.gz"
            for target in targets
        ]
        expected = original.replace(f'version "{info.current_tag[1:]}"', f'version "{newer[1:]}"')
        for pair in reconcile_formulae.update_formula.formula_text.iter_url_sha_pairs(original):
            url = pair.url.replace(f"/{info.current_tag}/", f"/{newer}/")
            self.assertIn(url, urls)
            expected = expected.replace(pair.url, url).replace(
                pair.sha, hashlib.sha256(url.encode()).hexdigest(),
            )

        download_order = [
            pair.url.replace(f"/{info.current_tag}/", f"/{newer}/")
            for pair in reconcile_formulae.update_formula.formula_text.iter_url_sha_pairs(original)
        ]
        self.assertCountEqual(download_order, urls)
        for dry_run in (False, True):
            for failed_download in (None, *urls):
                with self.subTest(dry_run=dry_run, failed_download=failed_download):
                    directory, root = self.make_tap()
                    self.addCleanup(directory.cleanup)
                    ocm = root / "Formula" / "ocm.rb"
                    ocm.write_text(original)
                    downloads = []

                    def response(request, data=None, timeout=None):
                        url = request.full_url
                        if url == "https://api.github.com/repos/openclaw/ocm/releases/latest":
                            return io.BytesIO(json.dumps({"tag_name": newer}).encode())
                        if url == "https://api.github.com/repos/openclaw/example/releases/latest":
                            return io.BytesIO(b'{"tag_name":"v1.2.3"}')
                        self.assertIn(url, urls)
                        downloads.append(url)
                        if url == failed_download:
                            raise reconcile_formulae.urllib.error.URLError("fixture download failed")
                        return io.BytesIO(url.encode())

                    def run(command, *, cwd, check):
                        self.assertTrue(check)
                        self.assertEqual(pathlib.Path(command[1]).name, "update_formula.py")
                        previous_directory = pathlib.Path.cwd()
                        os.chdir(cwd)
                        try:
                            self.assertEqual(reconcile_formulae.update_formula.main(command[2:]), 0)
                        finally:
                            os.chdir(previous_directory)

                    output = io.StringIO()
                    with (
                        mock.patch.object(reconcile_formulae.urllib.request.OpenerDirector, "open", side_effect=response),
                        mock.patch.object(reconcile_formulae.subprocess, "run", side_effect=run),
                        contextlib.redirect_stdout(output),
                    ):
                        summary = reconcile_formulae.reconcile(root, None, dry_run)
                    expected_downloads = (
                        download_order[:download_order.index(failed_download) + 1]
                        if failed_download else download_order
                    )
                    self.assertEqual(downloads, expected_downloads)
                    self.assertEqual(summary, reconcile_formulae.Summary(
                        scanned=2, current=1, drift=1,
                        updated=0 if failed_download else 1,
                        failed=1 if failed_download else 0,
                    ))
                    self.assertEqual(ocm.read_text(), original if dry_run or failed_download else expected)
                    self.assertEqual((root / "Formula" / "example.rb").read_text(), formula_text())
                    if dry_run and not failed_download:
                        self.assertIn("WOULD UPDATE ocm", output.getvalue())
                        for line in expected.splitlines():
                            if line.strip().startswith(('url "', 'sha256 "', 'version "')):
                                self.assertIn("+" + line, output.getvalue())

    def test_crabbox_reconciliation_uses_published_stable_releases_in_all_scan_modes(self) -> None:
        original = (ROOT / "Formula" / "crabbox.rb").read_text()
        info = reconcile_formulae.parse_formula(ROOT / "Formula" / "crabbox.rb")
        newer = f"v{info.current_version.major}.{info.current_version.minor + 1}.0"
        cases = (
            ("published", newer, False, False, "updated"),
            ("draft", newer, True, False, "skipped"),
            ("prerelease", newer, False, True, "skipped"),
            ("prerelease-tag", newer + "-rc.1", False, False, "skipped"),
            ("no-release", None, False, False, "skipped"),
            ("current", info.current_tag, False, False, "current"),
            ("downgrade", "v0.0.0", False, False, "refused"),
        )
        for selected in (None, "crabbox"):
            for dry_run in (False, True):
                for label, tag, draft, prerelease, outcome in cases:
                    with self.subTest(selected=selected, dry_run=dry_run, release=label):
                        directory, root = self.make_tap()
                        self.addCleanup(directory.cleanup)
                        crabbox = root / "Formula" / "crabbox.rb"
                        crabbox.write_text(original)
                        downloads = []

                        def response(request, data=None, timeout=None):
                            url = request.full_url
                            if url == "https://api.github.com/repos/openclaw/crabbox/releases/latest":
                                if tag is None:
                                    raise reconcile_formulae.urllib.error.HTTPError(url, 404, "no release", {}, None)
                                return io.BytesIO(json.dumps({
                                    "tag_name": tag, "draft": draft, "prerelease": prerelease,
                                }).encode())
                            if url == "https://api.github.com/repos/openclaw/example/releases/latest":
                                return io.BytesIO(b'{"tag_name":"v1.2.3","draft":false,"prerelease":false}')
                            expected = [
                                f"https://github.com/openclaw/crabbox/releases/download/{newer}/"
                                f"crabbox_{newer[1:]}_{target}.tar.gz"
                                for target in reconcile_formulae.update_formula.RELEASE_TARGETS
                            ]
                            self.assertIn(url, expected)
                            downloads.append(url)
                            return io.BytesIO(url.encode())

                        def run(command, *, cwd, check):
                            self.assertTrue(check)
                            self.assertEqual(pathlib.Path(command[1]).name, "update_formula.py")
                            previous_directory = pathlib.Path.cwd()
                            os.chdir(cwd)
                            try:
                                self.assertEqual(reconcile_formulae.update_formula.main(command[2:]), 0)
                            finally:
                                os.chdir(previous_directory)

                        output = io.StringIO()
                        with (
                            mock.patch.object(reconcile_formulae.urllib.request.OpenerDirector, "open", side_effect=response),
                            mock.patch.object(reconcile_formulae.subprocess, "run", side_effect=run) as update,
                            contextlib.redirect_stdout(output),
                        ):
                            summary = reconcile_formulae.reconcile(root, selected, dry_run)
                        expected_summary = reconcile_formulae.Summary(scanned=1 if selected else 2)
                        if not selected:
                            expected_summary.current = 1
                        setattr(expected_summary, outcome, getattr(expected_summary, outcome) + 1)
                        if outcome == "updated":
                            expected_summary.drift = 1
                            self.assertEqual(update.call_count, 1)
                            self.assertEqual(len(downloads), 4)
                            expected = original
                            for match in reconcile_formulae.update_formula.formula_text.iter_url_sha_pairs(original):
                                target = reconcile_formulae.update_formula.formula_text.classify_target(match.url, {}, info.current_tag[1:])
                                url = next(url for url in downloads if url.endswith(f"_{target}.tar.gz"))
                                expected = expected.replace(match.url, url).replace(
                                    match.sha, hashlib.sha256(url.encode()).hexdigest(),
                                )
                            if dry_run:
                                self.assertIn("WOULD UPDATE crabbox", output.getvalue())
                                for line in expected.splitlines():
                                    if line.strip().startswith(('url "', 'sha256 "')):
                                        self.assertIn("+" + line, output.getvalue())
                            self.assertEqual(crabbox.read_text(), original if dry_run else expected)
                        else:
                            update.assert_not_called()
                            self.assertEqual(downloads, [])
                            self.assertEqual(crabbox.read_text(), original)
                        self.assertEqual(summary, expected_summary)
                        self.assertEqual((root / "Formula" / "example.rb").read_text(), formula_text())

    def test_crabbox_and_another_stale_formula_both_reconcile(self) -> None:
        directory, root = self.make_tap()
        self.addCleanup(directory.cleanup)
        crabbox = root / "Formula" / "crabbox.rb"
        crabbox.write_bytes((ROOT / "Formula" / "crabbox.rb").read_bytes())
        lookup = mock.Mock(return_value=reconcile_formulae.Release("v99.0.0", False, False))
        def updater(root: pathlib.Path, info: reconcile_formulae.FormulaInfo, tag: str, dry_run: bool) -> None:
            self.assertFalse(dry_run)
            previous_directory = pathlib.Path.cwd()
            os.chdir(root)
            try:
                self.assertEqual(reconcile_formulae.update_formula.main([
                    "--formula", info.name, "--tag", tag, "--repository", info.repository, *info.update_options,
                ]), 0)
            finally:
                os.chdir(previous_directory)

        with mock.patch.object(reconcile_formulae.update_formula, "sha256", return_value="e" * 64) as download:
            summary = reconcile_formulae.reconcile(root, None, False, lookup, updater)
        self.assertEqual(summary, reconcile_formulae.Summary(scanned=2, drift=2, updated=2))
        self.assertCountEqual(lookup.call_args_list, [mock.call("openclaw/crabbox"), mock.call("openclaw/example")])
        self.assertEqual(download.call_count, 8)
        for name in ("crabbox", "example"):
            updated = (root / "Formula" / f"{name}.rb").read_text()
            self.assertEqual(updated.count(f"https://github.com/openclaw/{name}/releases/download/v99.0.0/"), 4)
            self.assertEqual(updated.count('sha256 "' + "e" * 64 + '"'), 4)

    def test_no_drift_does_not_run_updater_or_change_formula(self) -> None:
        directory, root = self.make_tap()
        self.addCleanup(directory.cleanup)
        path = root / "Formula" / "example.rb"
        before = path.read_text()
        updates: list[str] = []
        summary = reconcile_formulae.reconcile(
            root,
            None,
            False,
            release_lookup=lambda _: reconcile_formulae.Release("v1.2.3", False, False),
            updater=lambda _root, _info, tag, _dry_run: updates.append(tag),
        )
        self.assertEqual(summary.current, 1)
        self.assertEqual(summary.drift, 0)
        self.assertEqual(updates, [])
        self.assertEqual(path.read_text(), before)

    def test_dry_run_detects_exactly_one_stale_formula(self) -> None:
        directory, root = self.make_tap()
        self.addCleanup(directory.cleanup)
        second = formula_text().replace("Example", "Current").replace(
            "openclaw/example", "openclaw/current"
        ).replace("example", "current")
        (root / "Formula" / "current.rb").write_text(second)
        updates: list[tuple[str, str, bool]] = []

        def latest(repository: str) -> reconcile_formulae.Release:
            tag = "v1.2.4" if repository == "openclaw/example" else "v1.2.3"
            return reconcile_formulae.Release(tag, False, False)

        summary = reconcile_formulae.reconcile(
            root,
            None,
            True,
            release_lookup=latest,
            updater=lambda _root, info, tag, dry_run: updates.append((info.name, tag, dry_run)),
        )
        self.assertEqual(summary.scanned, 2)
        self.assertEqual(summary.drift, 1)
        self.assertEqual(summary.updated, 1)
        self.assertEqual(updates, [("example", "v1.2.4", True)])

    def test_refuses_downgrade(self) -> None:
        directory, root = self.make_tap()
        self.addCleanup(directory.cleanup)
        updates: list[str] = []
        summary = reconcile_formulae.reconcile(
            root,
            None,
            False,
            release_lookup=lambda _: reconcile_formulae.Release("v1.2.2", False, False),
            updater=lambda _root, _info, tag, _dry_run: updates.append(tag),
        )
        self.assertEqual(summary.refused, 1)
        self.assertEqual(summary.drift, 0)
        self.assertEqual(updates, [])

    def test_skips_prerelease_even_if_release_flag_is_wrong(self) -> None:
        directory, root = self.make_tap()
        self.addCleanup(directory.cleanup)
        updates: list[str] = []
        summary = reconcile_formulae.reconcile(
            root,
            None,
            False,
            release_lookup=lambda _: reconcile_formulae.Release("v1.2.4-rc.1", False, False),
            updater=lambda _root, _info, tag, _dry_run: updates.append(tag),
        )
        self.assertEqual(summary.skipped, 1)
        self.assertEqual(updates, [])

    def test_unparseable_formula_does_not_block_later_formulae(self) -> None:
        directory, root = self.make_tap("class Broken < Formula\nend\n")
        self.addCleanup(directory.cleanup)
        (root / "Formula" / "working.rb").write_text(
            formula_text().replace("Example", "Working").replace(
                "openclaw/example", "openclaw/working"
            ).replace("example", "working")
        )
        summary = reconcile_formulae.reconcile(
            root,
            None,
            False,
            release_lookup=lambda _: reconcile_formulae.Release("v1.2.3", False, False),
        )
        self.assertEqual(summary.scanned, 2)
        self.assertEqual(summary.skipped, 1)
        self.assertEqual(summary.current, 1)

    def test_invalid_artifact_template_does_not_block_later_formulae(self) -> None:
        bad = '''class Example < Formula
  desc "Example"
  homepage "https://github.com/openclaw/example"
  version "1.2.3"
  license "MIT"

  url "https://github.com/openclaw/example/releases/download/v1.2.3/example_v1.2.3_{oops}.tar.gz"
  sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
end
'''
        directory, root = self.make_tap(bad)
        self.addCleanup(directory.cleanup)
        bad_path = root / "Formula" / "example.rb"
        (root / "Formula" / "working.rb").write_text(
            formula_text().replace("Example", "Working").replace(
                "openclaw/example", "openclaw/working"
            ).replace("example", "working")
        )
        with self.assertRaises(ValueError):
            reconcile_formulae.parse_formula(bad_path)
        summary = reconcile_formulae.reconcile(
            root,
            None,
            False,
            release_lookup=lambda _: reconcile_formulae.Release("v1.2.3", False, False),
        )
        self.assertEqual(summary.scanned, 2)
        self.assertEqual(summary.skipped, 1)
        self.assertEqual(summary.current, 1)


if __name__ == "__main__":
    unittest.main()
