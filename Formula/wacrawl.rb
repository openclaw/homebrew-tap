class Wacrawl < Formula
  desc "Read-only WhatsApp Desktop archive CLI"
  homepage "https://github.com/openclaw/wacrawl"
  version "0.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.4/wacrawl_0.5.4_darwin_arm64.tar.gz"
      sha256 "234d333b048d7acef4d85f45a6fad7be0e4f5989509098444314329f3bedec9b"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.4/wacrawl_0.5.4_darwin_amd64.tar.gz"
      sha256 "43833774129f7ceaefb28a3da19f696fb97262c1c8c62d4f6cc0c312fbe3890d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.4/wacrawl_0.5.4_linux_arm64.tar.gz"
      sha256 "9f7b6d3be76b64bbb57da0460814b86ee181e8fe1015ab8c8ad0cda65834a6ba"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.4/wacrawl_0.5.4_linux_amd64.tar.gz"
      sha256 "d98957c5ad79655d805cccc1908415f21390fb6adceade06b11437d3447b4fb4"
    end
  end

  def install
    bin.install "wacrawl"
  end

  def caveats
    <<~EOS
      wacrawl reads WhatsApp Desktop data from:
        ~/Library/Group Containers/group.net.whatsapp.WhatsApp.shared

      It writes its archive to:
        ~/.wacrawl/wacrawl.db

      Quick start:
        wacrawl doctor
        wacrawl import
        wacrawl status
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wacrawl --version")
  end
end
