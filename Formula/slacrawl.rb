class Slacrawl < Formula
  desc "Go-based CLI for mirroring Slack workspace data into local SQLite"
  homepage "https://github.com/openclaw/slacrawl"
  version "0.13.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.1/slacrawl_0.13.1_darwin_arm64.tar.gz"
      sha256 "e40ec97e032fe572dc63a352f5adc74c5fd4d08cebf0464097a8951035c69d6e"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.1/slacrawl_0.13.1_darwin_amd64.tar.gz"
      sha256 "1d7fd191a59f3bc869f51b8b01f3e40745f3793ed74d101f682666afc249f74a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.1/slacrawl_0.13.1_linux_arm64.tar.gz"
      sha256 "88c1354fb71ca36385c11dd561820625d53e3147ae322e0007fa583a8a34793c"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.1/slacrawl_0.13.1_linux_amd64.tar.gz"
      sha256 "e19754fa62588aa935754bdfc285db6e6cb55f3b3675df2a9152ded6ac2403de"
    end
  end

  def install
    bin.install "slacrawl"
  end

  test do
    assert_match "Usage of slacrawl:", shell_output("#{bin}/slacrawl --help")
  end
end
