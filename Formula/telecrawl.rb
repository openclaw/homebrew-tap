class Telecrawl < Formula
  desc "Telegram Desktop archive CLI with encrypted Git backups"
  homepage "https://github.com/openclaw/telecrawl"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.6.1/telecrawl_0.6.1_darwin_arm64.tar.gz"
      sha256 "ccc4679c43f5c21631a763dc9bd00eb987b98b954de7d92217fdfe11e52ce3ed"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.6.1/telecrawl_0.6.1_darwin_amd64.tar.gz"
      sha256 "3ed77f090ad5e5192f92b3503cd60b0069bf8245c436cd75767150445232f03e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.6.1/telecrawl_0.6.1_linux_arm64.tar.gz"
      sha256 "af13ae26ba62e17b209c9d8f1b3eecdf5fa4619c7d7a6578aac944256b5ede4c"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.6.1/telecrawl_0.6.1_linux_amd64.tar.gz"
      sha256 "acff3bf73135938e71ad06738ebde72e68f3b37eb50da034e91da1165413f8d1"
    end
  end

  def install
    bin.install "telecrawl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telecrawl --version")
  end
end
