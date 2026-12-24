class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.52.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.52.0/gogcli_0.52.0_darwin_arm64.tar.gz"
      sha256 "ec8ab05d7ff2bb60143c5fd7f451d59a243970d39ccb9bbece64b2c4aeb7c8d3"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.52.0/gogcli_0.52.0_darwin_amd64.tar.gz"
      sha256 "18ebcd5e78c206c24374d91f88494a1cabb95bba1ac78ba7ecf6503492704b92"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.52.0/gogcli_0.52.0_linux_arm64.tar.gz"
      sha256 "cfea91532d65990c0d41cf5f89dce197210e5a230dc4f2cbce04a2fba2679b37"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.52.0/gogcli_0.52.0_linux_amd64.tar.gz"
      sha256 "17d143efb77a1ef582e71b67b41f1cca815660380f0d3ea8892175654b12c50d"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
