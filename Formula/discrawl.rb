class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.25.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.3/discrawl_0.25.3_darwin_arm64.tar.gz"
      sha256 "5cf24c8e86e8264b9bfb2f0d3e81fcd0ae3801f1dcf6ea34b12aaec8486aa0ec"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.3/discrawl_0.25.3_darwin_amd64.tar.gz"
      sha256 "c10b848b979244c53f2d6f8bae7d11bfbcb1d4983fdab203f7ed7c3a811be294"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.3/discrawl_0.25.3_linux_arm64.tar.gz"
      sha256 "8454ad99c5cbe3223bd2a747b4c06f183cf59e46946a960b47ca0273ce31a27f"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.3/discrawl_0.25.3_linux_amd64.tar.gz"
      sha256 "157d092027440526091c937d5627a89a3731e52882cc75cdb0006ca5243c5882"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
