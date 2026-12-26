# frozen_string_literal: true

class Autoreview < Formula
  desc "Independent code review of commits, branches and local changes"
  homepage "https://github.com/openclaw/autoreview"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/autoreview/releases/download/v0.13.0/autoreview-0.13.0-darwin-arm64.tar.gz"
      sha256 "1111111111111111111111111111111111111111111111111111111111111111"
    else
      url "https://github.com/openclaw/autoreview/releases/download/v0.13.0/autoreview-0.13.0-darwin-x64.tar.gz"
      sha256 "2222222222222222222222222222222222222222222222222222222222222222"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/autoreview/releases/download/v0.13.0/autoreview-0.13.0-linux-arm64.tar.gz"
      sha256 "3333333333333333333333333333333333333333333333333333333333333333"
    else
      url "https://github.com/openclaw/autoreview/releases/download/v0.13.0/autoreview-0.13.0-linux-x64.tar.gz"
      sha256 "4444444444444444444444444444444444444444444444444444444444444444"
    end
  end

  depends_on "git"

  def install
    bin.install "autoreview"
    (libexec/"skills").install "skills/autoreview"
    libexec.install "LICENSE"
  end

  def caveats
    "Skill resources: #{opt_libexec}/skills/autoreview. Register the skill in your agent configuration explicitly."
  end

  test do
    system bin/"autoreview", "skill", "verify", "--dir", libexec/"skills/autoreview"
    assert_match "--dry-run", shell_output("#{bin}/autoreview --help")
  end
end
