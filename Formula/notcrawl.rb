class Notcrawl < Formula
  desc "Local-first Notion crawler into SQLite and normalized Markdown"
  homepage "https://github.com/openclaw/notcrawl"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.0/notcrawl_0.7.0_darwin_arm64.tar.gz"
      sha256 "09c50dd37f6b963fe9dfd5fd3d80f9a70152a97ab512492441771fa032ad1ec0"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.0/notcrawl_0.7.0_darwin_amd64.tar.gz"
      sha256 "73a1a0f24790600e2c4379aa61dc15879ebd93c1213a7556c9ac7548a0489b8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.0/notcrawl_0.7.0_linux_arm64.tar.gz"
      sha256 "c302af045d74de75d3eddffdff1a30089dbc32fa3b3d37ba95755c350d92e3ac"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.0/notcrawl_0.7.0_linux_amd64.tar.gz"
      sha256 "90bb26923a25cead4ca5efa2954e208463002bed89969e53478decf1b6ef0100"
    end
  end

  def install
    bin.install "notcrawl"
  end

  test do
    assert_match "Usage of notcrawl:", shell_output("#{bin}/notcrawl --help")
  end
end
