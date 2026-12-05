class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.48.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.3/gogcli_0.48.3_darwin_arm64.tar.gz"
      sha256 "ae3df04071290efbe226e533330ef255e78b98a7c2f00caf887bafd36bca5bae"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.3/gogcli_0.48.3_darwin_amd64.tar.gz"
      sha256 "999cce2b05ee77ee0bcb0ef15b8b66e0fc059285d1187c6334ea9d46ae65570b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.3/gogcli_0.48.3_linux_arm64.tar.gz"
      sha256 "f204c043817812652aa2fc0ea07f6c1e704b534abd51a57563815a8a5c732dfb"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.48.3/gogcli_0.48.3_linux_amd64.tar.gz"
      sha256 "b39bcf79392def0f6df58d317c78b971dfbc7a3afae2a228b9fb1f675e0419e2"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
