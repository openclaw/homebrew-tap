class Telecrawl < Formula
  desc "Telegram Desktop archive CLI with encrypted Git backups"
  homepage "https://github.com/openclaw/telecrawl"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.7.0/telecrawl_0.7.0_darwin_arm64.tar.gz"
      sha256 "5b942b55ca44174962ac2065cc030c0e65fe37091c7f411c82bf1aed9020aaa0"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.7.0/telecrawl_0.7.0_darwin_amd64.tar.gz"
      sha256 "b0a417ac279f1b502b12658e1979f98cb7769d7b100db12bed60afbef83b95a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/telecrawl/releases/download/v0.7.0/telecrawl_0.7.0_linux_arm64.tar.gz"
      sha256 "27fb070d8d42150b87e287b951490f1e61631953c7510e759dae1699d91264ea"
    else
      url "https://github.com/openclaw/telecrawl/releases/download/v0.7.0/telecrawl_0.7.0_linux_amd64.tar.gz"
      sha256 "094e122e7b4db92667919da3355fff10f8013b8b8a761aec08984f76e42d1f04"
    end
  end

  def install
    bin.install "telecrawl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telecrawl --version")
  end
end
