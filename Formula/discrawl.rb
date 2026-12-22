class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.25.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.1/discrawl_0.25.1_darwin_arm64.tar.gz"
      sha256 "5f519a63d275cf776e672a4c243b82fc5c668c40834853fdcff64a5cbafa9b1c"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.1/discrawl_0.25.1_darwin_amd64.tar.gz"
      sha256 "578a7d27c71f665af4416e728ce036764abed5e12b1b5fd45d0696f54e991897"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.1/discrawl_0.25.1_linux_arm64.tar.gz"
      sha256 "c2a40b37e554471af66013a943edce0376efd3c8cd05ceffde06b7716c505a6f"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.1/discrawl_0.25.1_linux_amd64.tar.gz"
      sha256 "45cb6b865d5cbe4c04fb7fc31a48a21cd157781dea6514ed57c504b4393c7fb1"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
