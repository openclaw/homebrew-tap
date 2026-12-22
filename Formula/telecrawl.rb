class Telecrawl < Formula
  desc "Telegram Desktop archive CLI with encrypted Git backups"
  homepage "https://github.com/openclaw/telecrawl"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.2/telecrawl_0.8.2_darwin_arm64.tar.gz"
      sha256 "8eb9742cee6094c05d38c134ac06b6e598fb7e490296d2197bdb1fc0e5c9cbcc"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.2/telecrawl_0.8.2_darwin_amd64.tar.gz"
      sha256 "f8fd5346a99fa731effff6bc84eeb5c330c9500388704009663c058504a725ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.2/telecrawl_0.8.2_linux_arm64.tar.gz"
      sha256 "3383d197675f72f37689cf4e369a62aa19581d36f9532f48bf8547caea20a898"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.2/telecrawl_0.8.2_linux_amd64.tar.gz"
      sha256 "e5ff2e515f2cac9182e8b0125e792b14415c983777a39face4bea90046760484"
    end
  end

  def install
    bin.install "telecrawl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telecrawl --version")
  end
end
