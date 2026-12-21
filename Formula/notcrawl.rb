class Notcrawl < Formula
  desc "Local-first Notion crawler into SQLite and normalized Markdown"
  homepage "https://github.com/openclaw/notcrawl"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.15/notcrawl_0.6.15_darwin_arm64.tar.gz"
      sha256 "9520494cf9b0ba16fb6d8527bc44ce7d3311fc4ad94b301e4c0286e7e2102558"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.15/notcrawl_0.6.15_darwin_amd64.tar.gz"
      sha256 "699397dc6727b94565e33523c893a7eed61ea145584d400264654f72c036855d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.15/notcrawl_0.6.15_linux_arm64.tar.gz"
      sha256 "1835871cb6ba3328f0af3a5f40ccb61a679962691c8144ea22b5e28a1922e36b"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.6.15/notcrawl_0.6.15_linux_amd64.tar.gz"
      sha256 "2f3fd3f47eb960b1f9b42b6268bafcb56f057f2457e2145e454b98f504c23b43"
    end
  end

  def install
    bin.install "notcrawl"
  end

  test do
    assert_match "Usage of notcrawl:", shell_output("#{bin}/notcrawl --help")
  end
end
