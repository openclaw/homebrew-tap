class Slacrawl < Formula
  desc "Go-based CLI for mirroring Slack workspace data into local SQLite"
  homepage "https://github.com/openclaw/slacrawl"
  version "0.13.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.2/slacrawl_0.13.2_darwin_arm64.tar.gz"
      sha256 "b1f55408469911b011e03425d46f5ce56243b9302e1c870c98025da125be0622"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.2/slacrawl_0.13.2_darwin_amd64.tar.gz"
      sha256 "974f4ee29ab866fb0253f493fc1fd8138938028aa10f082e49a2c3e6c8abc078"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.2/slacrawl_0.13.2_linux_arm64.tar.gz"
      sha256 "9560f5316b16612cc9cea849d67160afc03022d2ad47599398e58671b04181bb"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.13.2/slacrawl_0.13.2_linux_amd64.tar.gz"
      sha256 "f73c5815b108fb6f5984040f86ce5d0dffa26eaa19ea1e8aece37169f6503ff3"
    end
  end

  def install
    bin.install "slacrawl"
  end

  test do
    assert_match "Usage of slacrawl:", shell_output("#{bin}/slacrawl --help")
  end
end
