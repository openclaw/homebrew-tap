class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.51.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.51.0/gogcli_0.51.0_darwin_arm64.tar.gz"
      sha256 "03b1a5806176fa12b0c7695594663f80a6d1ab6673ecac982b47235bb569bf29"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.51.0/gogcli_0.51.0_darwin_amd64.tar.gz"
      sha256 "334c02d1a580f0db97444d1be499ca5281459d705ce4cc3edde5c9b8dc1cf2ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.51.0/gogcli_0.51.0_linux_arm64.tar.gz"
      sha256 "746d5f73952d3fd4a25ea4b058cde6c4337231476512e3b90dc4c13a29c0a7c9"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.51.0/gogcli_0.51.0_linux_amd64.tar.gz"
      sha256 "a4cef832a452d8f1c89499545da26f748bcf346614be06ff1a993983675353ef"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
