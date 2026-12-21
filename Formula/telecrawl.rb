class Telecrawl < Formula
  desc "Telegram Desktop archive CLI with encrypted Git backups"
  homepage "https://github.com/openclaw/telecrawl"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.0/telecrawl_0.8.0_darwin_arm64.tar.gz"
      sha256 "fbbd85887067800a7871a9547df19c6c64e92232bc6a5c7868562c596104542c"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.0/telecrawl_0.8.0_darwin_amd64.tar.gz"
      sha256 "7844f5193a8a34b9a9b4cb80e454c04320cea7c80b518699d2f07ea423981d56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.0/telecrawl_0.8.0_linux_arm64.tar.gz"
      sha256 "9d81ce543aff60a190d54429390c62d9c9828c6942e1defa0581babfd5801cee"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.0/telecrawl_0.8.0_linux_amd64.tar.gz"
      sha256 "37a322ffc2f3f3a628b43403a347708ce9e38964cbc081fbe6047d3c961861f2"
    end
  end

  def install
    bin.install "telecrawl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telecrawl --version")
  end
end
