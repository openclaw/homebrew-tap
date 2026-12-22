class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.25.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.2/discrawl_0.25.2_darwin_arm64.tar.gz"
      sha256 "e8f90966cce5835d12eaab0a3f3685de2c4710d097c697acd0e0ff64c7895382"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.2/discrawl_0.25.2_darwin_amd64.tar.gz"
      sha256 "0c158f2c90a1ca4f5fe9455d6f52b7b3cdd33e5c850a501b512245eda52ce62b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.2/discrawl_0.25.2_linux_arm64.tar.gz"
      sha256 "026ca46e35a4f8aaf7504b0c5c54c5e47b33ffd6739eb4c71a37a0eea6a9f710"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.25.2/discrawl_0.25.2_linux_amd64.tar.gz"
      sha256 "2eb7785fc57bc43c7a91af8d7cab26665beb15690400630ed00a7483f3d19b06"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
