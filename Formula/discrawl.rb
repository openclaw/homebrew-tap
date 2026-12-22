class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.0/discrawl_0.25.0_darwin_arm64.tar.gz"
      sha256 "7dfbdd6a23511f61d39e3dddcfb095403b57e5f2d497ec6d071f53e5e09e59ce"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.0/discrawl_0.25.0_darwin_amd64.tar.gz"
      sha256 "d93069cd6d58b29184ceb3fe8cbe7fa415cc81e6949a50435939b2f383e2c27c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.0/discrawl_0.25.0_linux_arm64.tar.gz"
      sha256 "e0e5d9e14090f10f118eedf74cf78972523ec653204b80620d513deb377fd71c"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.0/discrawl_0.25.0_linux_amd64.tar.gz"
      sha256 "bb97168c00a3272dbe39e59d9177ff41392cb6bb42c5c5205c25f36c48bfba28"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
