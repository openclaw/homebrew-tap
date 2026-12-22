class Wacrawl < Formula
  desc "Read-only WhatsApp Desktop archive CLI"
  homepage "https://github.com/openclaw/wacrawl"
  version "0.5.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.6/wacrawl_0.5.6_darwin_arm64.tar.gz"
      sha256 "9e5aeae12bb7302139a3d4b88b783e010aecc5261e7431325b7304aa8fe51698"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.6/wacrawl_0.5.6_darwin_amd64.tar.gz"
      sha256 "af86796eb98d6c27e25ed14b3699bdab243faa12ac0bad40c192c38d7b5b912c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.6/wacrawl_0.5.6_linux_arm64.tar.gz"
      sha256 "7f3e9b7b573e5d22e802d17362812b3fb498d90c1542ad18a79a4cdd00b98d76"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.6/wacrawl_0.5.6_linux_amd64.tar.gz"
      sha256 "0c1cf6891658844e3d2aeaccd2cddbecc7a4973c308b8aea8333a92348479750"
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
