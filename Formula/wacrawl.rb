class Wacrawl < Formula
  desc "Read-only WhatsApp Desktop archive CLI"
  homepage "https://github.com/openclaw/wacrawl"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.2/wacrawl_0.5.2_darwin_arm64.tar.gz"
      sha256 "278358641d1134cb883bf3bcd00ba4db27afcf78a8ee1d4b16aadc219e13e9a5"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.2/wacrawl_0.5.2_darwin_amd64.tar.gz"
      sha256 "5a1176535f1683325e4ee1fcdd9efb541663d30f8777cad91e7d1dea6fc34536"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.2/wacrawl_0.5.2_linux_arm64.tar.gz"
      sha256 "3d5bc409f03cd46838862d51613d3d8a94eb33deeb72f23cc20c523238a0c057"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.2/wacrawl_0.5.2_linux_amd64.tar.gz"
      sha256 "592d0b0041789a40ea5efdb88594dc3ef0673282723fa5d3ad8581e0da45bec7"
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
