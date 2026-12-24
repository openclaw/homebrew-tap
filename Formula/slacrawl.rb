class Slacrawl < Formula
  desc "Go-based CLI for mirroring Slack workspace data into local SQLite"
  homepage "https://github.com/openclaw/slacrawl"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.0/slacrawl_0.14.0_darwin_arm64.tar.gz"
      sha256 "1fe0bf2b5d5d9b28d1694b65e1df4a4b206da0e10132a05381d815463f5819e2"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.0/slacrawl_0.14.0_darwin_amd64.tar.gz"
      sha256 "fb20285d3a6f54346c8b00473f44a7ff0439e580f5062f2c308074b33018e35a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.0/slacrawl_0.14.0_linux_arm64.tar.gz"
      sha256 "f16584ab83d7a9e2914d2325708d0aa8ee47fbe864027dd673442396ea269887"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.14.0/slacrawl_0.14.0_linux_amd64.tar.gz"
      sha256 "444ec37d3a611b5e1751235cb1cbe89fbacc52c70023cb9c6272ab6406c0640c"
    end
  end

  def install
    bin.install "slacrawl"
  end

  test do
    assert_match "Usage of slacrawl:", shell_output("#{bin}/slacrawl --help")
  end
end
