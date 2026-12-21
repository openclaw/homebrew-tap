class Gogcli < Formula
  desc "Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more"
  homepage "https://github.com/openclaw/gogcli"
  version "0.50.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.0/gogcli_0.50.0_darwin_arm64.tar.gz"
      sha256 "e6f5ca97c51ae5c3800bc28df078315130df6e60c390ef89df51f69b41d8af80"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.0/gogcli_0.50.0_darwin_amd64.tar.gz"
      sha256 "9df5ae8b6c172bfc23207657198c4574c74c22d30958c13a9f8ccb7644e55cd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.0/gogcli_0.50.0_linux_arm64.tar.gz"
      sha256 "d3f6be9d628653e274b3b3dbaca04d610c411670382581fe724711e23d56577a"
    else
      url "https://github.com/openclaw/gogcli/releases/download/v0.50.0/gogcli_0.50.0_linux_amd64.tar.gz"
      sha256 "2011c630eb396f8e8bab5575acbf1f7153ed74c8eb278d8d98ba37be1187cd95"
    end
  end

  def install
    bin.install "gog"
  end

  test do
    assert_match "Google CLI", shell_output("#{bin}/gog --help")
  end
end
