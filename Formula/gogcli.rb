class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.50.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.1/gogcli_0.50.1_darwin_arm64.tar.gz"
      sha256 "4f4e8ca29978e28c654f5e17875c8c720406fd092e9e6df00c1e3a5711b46fb2"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.1/gogcli_0.50.1_darwin_amd64.tar.gz"
      sha256 "8610c2d7e31dc7264010c1870442ad0d0a10b6f4bc4e79c7c06c1408afe9ecb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.1/gogcli_0.50.1_linux_arm64.tar.gz"
      sha256 "158d497866baa8a915fda5266edc64c227260478e3eb6509f5c4d5ac81a16f83"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.1/gogcli_0.50.1_linux_amd64.tar.gz"
      sha256 "cf1607e54111459a5c5724c6e4e23dcf90d741ef60040b4d34e49792a06c4308"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
