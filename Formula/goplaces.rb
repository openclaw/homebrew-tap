class Goplaces < Formula
  desc "Go client and CLI for the Google Places API (New)"
  homepage "https://github.com/openclaw/goplaces"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.4/goplaces_0.5.4_darwin_arm64.tar.gz"
      sha256 "2bcda36db07593767c42bf9b17a1383289d64baaebb40a51e37730067d856390"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.4/goplaces_0.5.4_darwin_amd64.tar.gz"
      sha256 "d0ea98d706d147bf7afd8a999e73b29759df41711458b261ad6c332751288e9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.4/goplaces_0.5.4_linux_arm64.tar.gz"
      sha256 "c8115dbfb72fcf4c6658b23deaa2391d0ede7e91d3f250e465ae2f546e312e8d"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.4/goplaces_0.5.4_linux_amd64.tar.gz"
      sha256 "b7bad50c3191a085723a63d06d8b66464197c0f5994c40d528e32462c2ad0ee6"
    end
  end

  def install
    bin.install "goplaces"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/goplaces --version")
  end
end
