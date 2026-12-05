class Goplaces < Formula
  desc "Go client and CLI for the Google Places API (New)"
  homepage "https://github.com/openclaw/goplaces"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.1/goplaces_0.5.1_darwin_arm64.tar.gz"
      sha256 "3cf161c4649d4a75f4b6fed4b114b39b4d0e3c001435ad63706724b42ba9ab37"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.1/goplaces_0.5.1_darwin_amd64.tar.gz"
      sha256 "7af9d58f1a7f26d9910ed7471cc2b3752e390fe9f268be5ca9c3ea903aabb0fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.1/goplaces_0.5.1_linux_arm64.tar.gz"
      sha256 "8785b7225291c6d040f127c1fe3e3823970fa71aa02260d61174d98d5126e484"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.1/goplaces_0.5.1_linux_amd64.tar.gz"
      sha256 "ad33f744eda3b4eb8e0711b3f2d512b49ac3d69e5fe4cc509fcd1e1b6398bbc3"
    end
  end

  def install
    bin.install "goplaces"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/goplaces --version")
  end
end
