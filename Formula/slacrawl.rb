class Slacrawl < Formula
  desc "Go-based CLI for mirroring Slack workspace data into local SQLite"
  homepage "https://github.com/openclaw/slacrawl"
  version "0.14.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.1/slacrawl_0.14.1_darwin_arm64.tar.gz"
      sha256 "1619809c217fbf65ca902759e9354eb0af3bbbad3ef8b03623542c8978c1d70a"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.1/slacrawl_0.14.1_darwin_amd64.tar.gz"
      sha256 "12d013ea13b5217c436ca86533c70f8e7952fdb5854462227ce559806052a9e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.1/slacrawl_0.14.1_linux_arm64.tar.gz"
      sha256 "74064d5d42fe87755b5107714d7467d76dec825b0fb77af410906091a38004c1"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.1/slacrawl_0.14.1_linux_amd64.tar.gz"
      sha256 "962c2d995d91894ca33175d76736c55df7882e74464fae57f7feb272a401b777"
    end
  end

  def install
    bin.install "slacrawl"
  end

  test do
    assert_match "Usage of slacrawl:", shell_output("#{bin}/slacrawl --help")
  end
end
