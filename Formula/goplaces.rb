class Goplaces < Formula
  desc "Go client and CLI for the Google Places API (New)"
  homepage "https://github.com/openclaw/goplaces"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.2/goplaces_0.5.2_darwin_arm64.tar.gz"
      sha256 "55117db8aaca93c09e5e6eb7617114a43c4e266dee696ab70554f44d8a41326c"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.2/goplaces_0.5.2_darwin_amd64.tar.gz"
      sha256 "0ed7097e3e66581a86510357c38a8cacf35b3875444c42c59a2246c128b5771a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.2/goplaces_0.5.2_linux_arm64.tar.gz"
      sha256 "5338a32a85121335620137099c31d26f4494f3d6c7d4f278fe23bcd20e8ef628"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.2/goplaces_0.5.2_linux_amd64.tar.gz"
      sha256 "65138b319fb253586b9e2818ffc03cfccdb544535a6c39ab85b648329965ecf8"
    end
  end

  def install
    bin.install "goplaces"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/goplaces --version")
  end
end
