# frozen_string_literal: true

# Package the published helper without altering its source fingerprint.
class Autoreview < Formula
  desc "Structured code review with local AI command-line tools"
  homepage "https://github.com/openclaw/agent-skills"
  url "https://github.com/openclaw/agent-skills/releases/download/v0.12.0/source-0.12.0.tar.gz"
  sha256 "b1d094e9824bc3acca4895b025bab0d3d9255b2dadabae4429b760b537b6db5b"
  license "MIT"

  depends_on "git"
  depends_on "python@3.14"

  def install
    (libexec/"skills").install "skills/autoreview"
    libexec.install ".release-version", "LICENSE"
    # Keep the published helper bytes intact: --version fingerprints this file.
    (bin/"autoreview").write_env_script formula_opt_bin("python@3.14")/"python3.14",
                                        "\"#{libexec}/skills/autoreview/scripts/autoreview\"", {}
  end

  def caveats
    <<~EOS
      Skill resources: #{opt_libexec}/skills/autoreview
      This formula does not register or replace skills in your agent configuration.
      Reviews require a separately installed and configured supported engine CLI.
      Text reviews need no additional Python packages. For image reviews, run the
      packaged helper with a separately managed Python environment containing Pillow.
    EOS
  end

  test do
    helper = libexec/"skills/autoreview/scripts/autoreview"
    assert_equal "#{version}\n", (libexec/".release-version").read
    assert_path_exists libexec/"skills/autoreview/SKILL.md"
    assert_path_exists libexec/"skills/autoreview/references/engines.md"
    source_sha256 = Digest::SHA256.file(helper).hexdigest
    assert_equal "autoreview source-sha256:#{source_sha256}\n",
                 shell_output("#{bin}/autoreview --version")
    assert_match "--dry-run", shell_output("#{bin}/autoreview --help")

    # Claude dry-run probes CLI metadata. Reject every inference or tool call.
    # Linux Codex dry-run re-executes its binary inside a real sandbox.
    (testpath/"engine").write <<~SH
      #!/bin/sh
      test "$#" -eq 1 || exit 99
      case "$1" in
        --version) echo '2.1.296 (Claude Code)' ;;
        --help) echo '--safe-mode --setting-sources --strict-mcp-config --disallowedTools --tools' ;;
        *) exit 99 ;;
      esac
    SH
    chmod 0755, testpath/"engine"
    # The helper sanitizes child environments, so bypass Homebrew's internal Git shim.
    ENV["AUTOREVIEW_GIT"] = (formula_opt_bin("git")/"git").to_s
    (testpath/"repo").mkpath
    cd testpath/"repo" do
      system "git", "init", "--quiet"
      (testpath/"repo/example file.txt").write "trusted packaging fixture\n"
      system "git", "add", "example file.txt"
      system "git", "-c", "user.name=Package Test", "-c", "user.email=test@example.test",
             "commit", "--quiet", "--no-gpg-sign", "-m", "Packaging fixture"
      output = shell_output("#{bin}/autoreview --mode commit --commit HEAD --engine claude " \
                            "--claude-bin #{testpath}/engine --dry-run --max-review-passes 1 2>&1")
      assert_match "bundle: constructible", output
      assert_match "prompt: OK", output
      assert_match(/engine check: claude .* OK/, output)
    end
  end
end
