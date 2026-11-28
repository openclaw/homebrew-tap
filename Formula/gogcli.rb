class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.48.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.2/gogcli_0.48.2_darwin_arm64.tar.gz"
      sha256 "64403e9971c49ae64f62dafe74a490d8c6feb6cb1abaf6a9d0180bbae125123e"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.2/gogcli_0.48.2_darwin_amd64.tar.gz"
      sha256 "d38b8f438a53a834d989f3f53bf6cfeb7ea8e3362f78ef59a666aead349ce363"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.2/gogcli_0.48.2_linux_arm64.tar.gz"
      sha256 "1c6e36aab691910e7eb22098cabe8708fcc3c0bbd88b7254fc50dfccb0163553"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.2/gogcli_0.48.2_linux_amd64.tar.gz"
      sha256 "c7b36811552604714006891a5856feb8cfb98b580e9a5eec1888b554acc5cba1"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
