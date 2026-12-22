"""Invalid CLI scopes must stop before discovery or an update."""
import contextlib
import io
import pathlib
import sys
import unittest
from unittest import mock

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / ".github" / "scripts"))
import reconcile_formulae
import update_formula


class ScopeTests(unittest.TestCase):
    def check_options(self, main, defaults, options):
        for option in options:
            args = [item for key, value in defaults.items() if key != option for item in (key, value)]
            for suffix in ([], [""], [" \t "]):
                with self.subTest(option=option, value=suffix):
                    errors = io.StringIO()
                    with contextlib.redirect_stderr(errors), self.assertRaises(SystemExit) as error:
                        main([*args, option, *suffix])
                    self.assertEqual(error.exception.code, 2)
                    self.assertIn(option, errors.getvalue())

    def test_reconcile_scope(self):
        with mock.patch.object(reconcile_formulae, "formula_paths", return_value=[]) as paths:
            for flags in ([], ["--dry-run"]):
                self.check_options(lambda args: reconcile_formulae.main([*flags, *args]), {}, ["--formula", "--root"])
            paths.assert_not_called()

    def test_update_inputs(self):
        defaults = {"--formula": "example", "--repository": "example/tool", "--tag": "v1.0.0"}
        with mock.patch.object(update_formula, "sha256", side_effect=AssertionError("unexpected download")):
            self.check_options(update_formula.main, defaults, [
                *defaults, "--formula-profile", "--assets-json", "--description", "--macos-artifact",
                "--linux-url", "--artifact-template", "--artifact-url", "--target-aliases",
                "--darwin-amd64-sha256", "--darwin-arm64-sha256", "--linux-amd64-sha256",
                "--linux-arm64-sha256", "--source-tag-commit", "--source-tag-object", "--request-id",
                "--cask", "--cask-artifact",
            ])
