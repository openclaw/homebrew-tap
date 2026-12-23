class Wacrawl < Formula
  desc "Read-only WhatsApp Desktop archive CLI"
  homepage "https://github.com/openclaw/wacrawl"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.6.0/wacrawl_0.6.0_darwin_arm64.tar.gz"
      sha256 "ce23534c716523ef072128bfb3e7a7b9c9646d10f78725a674ef213e9a134274"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.6.0/wacrawl_0.6.0_darwin_amd64.tar.gz"
      sha256 "ad2b85a1a8cf60d7eab91a18b59836d91432dbd8808e9eff5937dfaff39fcfc4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.6.0/wacrawl_0.6.0_linux_arm64.tar.gz"
      sha256 "0d08b75c720a3ecfb77c8718790982aabc9f4d9362bfb8ba034f2025e2d57a77"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.6.0/wacrawl_0.6.0_linux_amd64.tar.gz"
      sha256 "a2ff9d1c76a2186234ad8a335cce6dacbfd38bc31baf3f0d633ae2cf59803d26"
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
