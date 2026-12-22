class Clawdex < Formula
  desc "Local-first address book backed by Markdown"
  homepage "https://github.com/openclaw/clawdex"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.1/clawdex_0.5.1_darwin_arm64.tar.gz"
      sha256 "0c837958777ef3b35d472c77a191fc94088ed45d3fba49ee2a9b57e9c8900aa7"
    else
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.1/clawdex_0.5.1_darwin_amd64.tar.gz"
      sha256 "bfda2ed6edf18da752b3f451acc5725968e6427aacd552d8016a4b06c97c7e6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.1/clawdex_0.5.1_linux_arm64.tar.gz"
      sha256 "7d522e859a10df7408d083b9f5d8ac2d6da9d8be52f1fcf8d27703d67391fbe0"
    else
      url "https://github.com/openclaw/clawdex/releases/download/v0.5.1/clawdex_0.5.1_linux_amd64.tar.gz"
      sha256 "3b42706180db912e0ecac6e8e778b3fc6ee7bef6cdd6ab1c1c0e117314f1b202"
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
