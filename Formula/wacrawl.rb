class Wacrawl < Formula
  desc "Read-only WhatsApp Desktop archive CLI"
  homepage "https://github.com/openclaw/wacrawl"
  version "0.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.3/wacrawl_0.5.3_darwin_arm64.tar.gz"
      sha256 "bdd3f5248e816e92e9ebd7c0ef3642ff0846b9d3e1fee869e5d76daf994c3197"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.3/wacrawl_0.5.3_darwin_amd64.tar.gz"
      sha256 "42daf4db8d5079240e424cb9476a4c462f46f73399763803b09cd180e14eb74f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.3/wacrawl_0.5.3_linux_arm64.tar.gz"
      sha256 "d00d91a0fd1b0fac2e1061b6da65f7b6b655dbc8ab54210ad83fef24b6330fae"
    else
      url "https://github.com/openclaw/wacrawl/releases/download/v0.5.3/wacrawl_0.5.3_linux_amd64.tar.gz"
      sha256 "697dfbf8e2e4303c0e450a5dc68ed7550da92dab746d2efdbb0c7b1201ddfbc8"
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
