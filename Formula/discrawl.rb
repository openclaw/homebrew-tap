class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.23.0/discrawl_0.23.0_darwin_arm64.tar.gz"
      sha256 "ba8282682acc029554f423b0a691ca69053010e58e1e7a0c3f78f284b2e89940"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.23.0/discrawl_0.23.0_darwin_amd64.tar.gz"
      sha256 "957df0b1fef0917f1eb78ecaff3698a03a1aa3ec822032a009a3128a246dc3f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.23.0/discrawl_0.23.0_linux_arm64.tar.gz"
      sha256 "9c0ecb7aa5a350e9f74c984a286dc9cba24e39690c672d6661b8ede0ee449d68"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.23.0/discrawl_0.23.0_linux_amd64.tar.gz"
      sha256 "d0060802816ae07d57de76d1e9d8246ee4050b7701bfd5f686d4430a3fdbc129"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
