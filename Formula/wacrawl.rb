class Wacrawl < Formula
  desc "Read-only WhatsApp Desktop archive CLI"
  homepage "https://github.com/openclaw/wacrawl"
  version "0.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.5/wacrawl_0.5.5_darwin_arm64.tar.gz"
      sha256 "37cc1ea956e778ed5272036cc957f7483b5a4b2e98c392cac1d5d4185104db94"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.5/wacrawl_0.5.5_darwin_amd64.tar.gz"
      sha256 "0900c63359ae550d39b40e4afbcd69c170e983c936444eafec42963aea769ad0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.5/wacrawl_0.5.5_linux_arm64.tar.gz"
      sha256 "620d91a198b53f38a1301e6b2bf6d7ffc99d969538abc938caa0e632e766567b"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.5/wacrawl_0.5.5_linux_amd64.tar.gz"
      sha256 "fb63525c67678a27a59c8b41bed471a4a5b2f7934eb66609c37aaf7900122540"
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
