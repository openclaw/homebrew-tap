class Notcrawl < Formula
  desc "Local-first Notion crawler into SQLite and normalized Markdown"
  homepage "https://github.com/openclaw/notcrawl"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.2/notcrawl_0.7.2_darwin_arm64.tar.gz"
      sha256 "93c4ca55b9c2965363796cac980fe0638132f40ec5c1270be20aee2b54e97586"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.2/notcrawl_0.7.2_darwin_amd64.tar.gz"
      sha256 "b9366fb432582d264846195a6c57f3ae8e07ea95fb9c172015204132bf84f1cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.2/notcrawl_0.7.2_linux_arm64.tar.gz"
      sha256 "957f08160a293db246ffae7e64582bf798f01a4e914217365fc5effb270a877b"
    else
      url "https://github.com/openclaw/notcrawl/releases/download/v0.7.2/notcrawl_0.7.2_linux_amd64.tar.gz"
      sha256 "3fa50997f584fce428f8c2fe18c6ca8c649970ad9d7dae15ec1fea463bc39fd8"
    end
  end

  def install
    bin.install "notcrawl"
  end

  test do
    assert_match "Usage of notcrawl:", shell_output("#{bin}/notcrawl --help")
  end
end
