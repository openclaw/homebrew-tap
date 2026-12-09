class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.49.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.49.0/gogcli_0.49.0_darwin_arm64.tar.gz"
      sha256 "e68ff7fe4a6dcc5082c9b869ec3a6481fd7ae9177b146916a72d375c9e556fe2"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.49.0/gogcli_0.49.0_darwin_amd64.tar.gz"
      sha256 "eace745d430319a3f44eb28202639c2653e36f7c44ff52c5cadc34abb757a090"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.49.0/gogcli_0.49.0_linux_arm64.tar.gz"
      sha256 "200c935e4d9fdc52106d7e29cdd0a845cfe27a15815cb6a47d9470a204487105"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.49.0/gogcli_0.49.0_linux_amd64.tar.gz"
      sha256 "f9e382a102ea6e0a4d5138b1f756768f9bc8b08e7d9fd84e22915cbd70ab5244"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
