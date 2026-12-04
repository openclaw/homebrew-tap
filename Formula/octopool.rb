class Octopool < Formula
  desc "Org-authenticated GitHub read relay and gh-compatible cache shim"
  homepage "https://github.com/openclaw/octopool"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/octopool/releases/download/v0.10.1/octopool_0.10.1_darwin_arm64.tar.gz"
      sha256 "4d6bff739040db2b8a7d109c3010a076a51fd0eef183604ccb8cfbce5a8961d1"
    else
      url "https://github.com/openclaw/octopool/releases/download/v0.10.1/octopool_0.10.1_darwin_amd64.tar.gz"
      sha256 "dfba53c4ed15312540802ff007c55ccefccecd9b31cfdce405c40d45221a5ec7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/octopool/releases/download/v0.10.1/octopool_0.10.1_linux_arm64.tar.gz"
      sha256 "478f01f139a5fd61c8b56b199d85b34b89c14da4111c581c838ec16a2e50ca8c"
    else
      url "https://github.com/openclaw/octopool/releases/download/v0.10.1/octopool_0.10.1_linux_amd64.tar.gz"
      sha256 "fca18d11ca7a12effbcc3394588e650046bd0f86ee35eb02211fb4730fb77c66"
    end
  end

  def install
    bin.install "octopool"
  end

  def caveats
    <<~EOS
      Run `octopool install-shim` to route gh through Octopool in every zsh.
    EOS
  end

  test do
    assert_match "octopool #{version}", shell_output("#{bin}/octopool version")
  end
end
