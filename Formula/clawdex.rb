class Clawdex < Formula
  desc "Local-first address book backed by Markdown"
  homepage "https://github.com/openclaw/clawdex"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.0/clawdex_0.5.0_darwin_arm64.tar.gz"
      sha256 "cae8edff5c15ecb40300193506670644f9f315af82ee29c0273ca6874547ee36"
    else
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.0/clawdex_0.5.0_darwin_amd64.tar.gz"
      sha256 "3d5bdf8fa5bcc23ba1a1f7e84b8982eee58b62e0430a571bd4cc79988d442b28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.0/clawdex_0.5.0_linux_arm64.tar.gz"
      sha256 "db835f20aa85f8f15d77927fd4f4e17a0af3b8e4b3b1af62c76f0ecc9ebac111"
    else
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.0/clawdex_0.5.0_linux_amd64.tar.gz"
      sha256 "6efce3e89c8c25d8d1ceb92ca4f3fe14ca11b566937c17fa818a9e5a3e71d585"
    end
  end

  skip_clean "bin/clawdex"

  def install
    bin.install "clawdex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clawdex --version")
  end
end
