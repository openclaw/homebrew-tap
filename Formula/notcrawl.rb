class Notcrawl < Formula
  desc "Local-first Notion crawler into SQLite and normalized Markdown"
  homepage "https://github.com/openclaw/notcrawl"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.1/notcrawl_0.7.1_darwin_arm64.tar.gz"
      sha256 "2b6517deefb5ad531d42b7cfa0eef1cd23529401c4ac423835a9614f36d24019"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.1/notcrawl_0.7.1_darwin_amd64.tar.gz"
      sha256 "0b6f9d700c51abf3625ff17873caaf06952396a1a8dfb3b4500f5cf7dc9e0b2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.1/notcrawl_0.7.1_linux_arm64.tar.gz"
      sha256 "793dcea822394fa1ae61587831c9bd32a3027021c66a49cccf9e9d949b5d1c0c"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.1/notcrawl_0.7.1_linux_amd64.tar.gz"
      sha256 "63d6fa912f52ffeff678095b608e7ce149d7703a74d8bbfaa99c54bf0eb05cb3"
    end
  end

  def install
    bin.install "notcrawl"
  end

  test do
    assert_match "Usage of notcrawl:", shell_output("#{bin}/notcrawl --help")
  end
end
