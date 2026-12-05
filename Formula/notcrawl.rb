class Notcrawl < Formula
  desc "Local-first Notion crawler into SQLite and normalized Markdown"
  homepage "https://github.com/openclaw/notcrawl"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.14/notcrawl_0.6.14_darwin_arm64.tar.gz"
      sha256 "45a0c8f4da7b98c3bbb61e32abca7a55df2a90e4b380e4cfcf332521094c64fd"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.14/notcrawl_0.6.14_darwin_amd64.tar.gz"
      sha256 "65b04c929f0ac8642bc6f57c6f9a0dbc26c95c66d4c9318ba1b03812a46de5d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.14/notcrawl_0.6.14_linux_arm64.tar.gz"
      sha256 "f8e95a48da56dece1cea22dc9269cb882c7d80f823c74f3348b95fbf40174158"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.14/notcrawl_0.6.14_linux_amd64.tar.gz"
      sha256 "768ad225aee890995ac30a2f863d4ce2661fbc6d78d0e824bb19c9e23626fb55"
    end
  end

  def install
    bin.install "notcrawl"
  end

  test do
    assert_match "Usage of notcrawl:", shell_output("#{bin}/notcrawl --help")
  end
end
