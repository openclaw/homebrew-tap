class Slacrawl < Formula
  desc "Go-based CLI for mirroring Slack workspace data into local SQLite"
  homepage "https://github.com/openclaw/slacrawl"
  version "0.12.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.12.1/slacrawl_0.12.1_darwin_arm64.tar.gz"
      sha256 "6a5682911b02e7d5e395524a4855485ca763d682bb10aa56bd481530fdb4e83d"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.12.1/slacrawl_0.12.1_darwin_amd64.tar.gz"
      sha256 "0c8b49fefa370db7ee7f8fce8f276a45d3790076ea4305e664888a19a58d9b13"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/slacrawl/releases/download/v0.12.1/slacrawl_0.12.1_linux_arm64.tar.gz"
      sha256 "9f339809d5eae9b73e04a3dbb6dbbb09f7e3c0761fb6edcbd2ae80c0973e048a"
    else
      url "https://github.com/openclaw/slacrawl/releases/download/v0.12.1/slacrawl_0.12.1_linux_amd64.tar.gz"
      sha256 "14f89b55f1a54f76cffbc0981193b90b9af9c6beed58ba933affccae90dfa4db"
    end
  end

  def install
    bin.install "slacrawl"
  end

  test do
    assert_match "Usage of slacrawl:", shell_output("#{bin}/slacrawl --help")
  end
end
