class Slacrawl < Formula
  desc "Go-based CLI for mirroring Slack workspace data into local SQLite"
  homepage "https://github.com/openclaw/slacrawl"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.0/slacrawl_0.13.0_darwin_arm64.tar.gz"
      sha256 "c2d6c728da71efcde35a03b1d6e2b6a8c83855763089e2c1c7c40065952efe98"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.0/slacrawl_0.13.0_darwin_amd64.tar.gz"
      sha256 "c5993952ca04df3bcc3ff3ae401c4e98592a35131df1ea98f14d405b09514707"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.0/slacrawl_0.13.0_linux_arm64.tar.gz"
      sha256 "e7644ebfd386c10782deba0ac05331846f5040547c5dd4c8bb831b407580e891"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.0/slacrawl_0.13.0_linux_amd64.tar.gz"
      sha256 "c28cadf5fe080bafbbc138ddf9a795d22a11c2fab9cf2a1951396f762f3a4f92"
    end
  end

  def install
    bin.install "slacrawl"
  end

  test do
    assert_match "Usage of slacrawl:", shell_output("#{bin}/slacrawl --help")
  end
end
