import os
import pathlib
import subprocess
import unittest


class IntelHomebrewSetupTests(unittest.TestCase):
    def test_ocm_trusts_only_the_checked_formula_when_supported(self):
        script = pathlib.Path(__file__).with_name("smoke_ocm.sh").read_text()
        start = script.index("if brew trust --help", script.index('cmp "$GITHUB_WORKSPACE/Formula/ocm.rb"'))
        end = script.index("brew test", start)
        for supported in ("yes", "no"):
            with self.subTest(supported=supported):
                result = subprocess.run(
                    ["/bin/bash", "-ec", """
                    brew() {
                      if [ "$*" = "trust --help" ]; then test "$supported" = yes; return; fi
                      echo "$@"
                    }
                    """ + script[start:end]],
                    env={"formula": "openclaw/tap/ocm", "supported": supported},
                    check=True, capture_output=True, text=True,
                )
                expected = ["trust --formula openclaw/tap/ocm"] if supported == "yes" else []
                self.assertEqual(result.stdout.splitlines(), [*expected, "install --formula openclaw/tap/ocm"])

    def test_refuses_non_disposable_macos_environments(self):
        script = pathlib.Path(__file__).with_name("setup_intel_homebrew.sh")
        environments = [
            {},
            {"GITHUB_ACTIONS": "true", "RUNNER_ENVIRONMENT": "self-hosted", "RUNNER_OS": "macOS"},
            {"GITHUB_ACTIONS": "true", "RUNNER_ENVIRONMENT": "github-hosted", "RUNNER_OS": "Linux"},
        ]
        for environment in environments:
            with self.subTest(environment=environment):
                result = subprocess.run(
                    ["/bin/bash", str(script)],
                    env={"PATH": os.defpath, **environment},
                    capture_output=True,
                    text=True,
                    check=False,
                )
                self.assertEqual(result.returncode, 1)
                self.assertIn("restricted to disposable GitHub-hosted macOS runners", result.stderr)


if __name__ == "__main__":
    unittest.main()
