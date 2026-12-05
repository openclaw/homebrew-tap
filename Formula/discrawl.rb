class Discrawl < Formula
  desc "Mirror Discord into SQLite and search server history locally"
  homepage "https://github.com/openclaw/discrawl"
  version "0.22.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/discrawl/releases/download/v0.22.0/discrawl_0.22.0_darwin_arm64.tar.gz"
      sha256 "e1797ca0a45f3d5949253186221dedf419b35023e3137ee87ace867c822f7cab"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.22.0/discrawl_0.22.0_darwin_amd64.tar.gz"
      sha256 "0bf2c4c6b569225b342f5a49af8d3b84fed69a1872ea7c2f9ba15fe5b47ce11a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/discrawl/releases/download/v0.22.0/discrawl_0.22.0_linux_arm64.tar.gz"
      sha256 "b775a6fce1eb6648b3429f877606bc2de1de9c55290e718b45e786bdff6dba38"
    else
      url "https://github.com/openclaw/discrawl/releases/download/v0.22.0/discrawl_0.22.0_linux_amd64.tar.gz"
      sha256 "915d998046bd0c11b3825a180c17606080f3845543da65aa29195ed32c4de27a"
    end
  end

  def install
    bin.install "discrawl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/discrawl --version").strip
  end
end
