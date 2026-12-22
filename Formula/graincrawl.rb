class Graincrawl < Formula
  desc "Local-first Granola crawler into SQLite and Markdown"
  homepage "https://github.com/openclaw/graincrawl"
  version "0.4.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.13/graincrawl_0.4.13_darwin_arm64.tar.gz"
      sha256 "a66dc74ed8b0a020ef1ccf749d0d00d34d3496531aeb2a6ab85bbb11a31452b6"
    else
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.13/graincrawl_0.4.13_darwin_amd64.tar.gz"
      sha256 "b6d285dc1a59732f914bc5788f9a3f85c43a8dda6aa6520e4665d0f8b96ed7b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.13/graincrawl_0.4.13_linux_arm64.tar.gz"
      sha256 "e040b273120a03bbd842915619577edbd0b6d11e783fca6dbb7243f8190ae270"
    else
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.13/graincrawl_0.4.13_linux_amd64.tar.gz"
      sha256 "4f7c755d324b29336d33e40269af9d5efa5af8916c140e32518e48f82be02dbb"
    end
  end

  def install
    bin.install "graincrawl"
  end

  test do
    assert_match "\"version\"", shell_output("#{bin}/graincrawl --json version")
  end
end
