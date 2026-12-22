class Telecrawl < Formula
  desc "Telegram Desktop archive CLI with encrypted Git backups"
  homepage "https://github.com/openclaw/telecrawl"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.1/telecrawl_0.8.1_darwin_arm64.tar.gz"
      sha256 "2ee493e1a6747021093cf2e4cbe60982bcd757c3c0ea947118d92d1851241630"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.1/telecrawl_0.8.1_darwin_amd64.tar.gz"
      sha256 "e392deb991b0119b7f914d768eb5241522afe75577b3e116d0395a5ca4633e1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.1/telecrawl_0.8.1_linux_arm64.tar.gz"
      sha256 "b626223eb8406ba8a989b54abb455308afa3a4a6dd583828e949be2986e36cf6"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.8.1/telecrawl_0.8.1_linux_amd64.tar.gz"
      sha256 "cd4cd008cd87c04c6ec615271cd7f8d9a92238d979c2fe9196c2530af5528f9d"
    end
  end

  def install
    bin.install "telecrawl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telecrawl --version")
  end
end
