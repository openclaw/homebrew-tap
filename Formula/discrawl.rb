class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.24.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.24.0/discrawl_0.24.0_darwin_arm64.tar.gz"
      sha256 "077c62ebaef43449b43141e1f4b5b71538eb7a1648573a4cb6f65562e893fea4"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.24.0/discrawl_0.24.0_darwin_amd64.tar.gz"
      sha256 "1e30d539b21d9e5ea602456d5bf24284e93ed7e5bf76c4b6c73d24f75b6e7951"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.24.0/discrawl_0.24.0_linux_arm64.tar.gz"
      sha256 "e4741ccb0a4f05c444881a9a44f6e276b280a31e108bb7b7069f3c1aac21d85f"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.24.0/discrawl_0.24.0_linux_amd64.tar.gz"
      sha256 "012a4c31fd8238ebebdc61ce322ea8e8b29d63b0fa15fbd7f4e9bd62ae2398eb"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
