class Goplaces < Formula
  desc "Go client and CLI for the Google Places API (New)"
  homepage "https://github.com/openclaw/goplaces"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.3/goplaces_0.5.3_darwin_arm64.tar.gz"
      sha256 "a25d51628874df84fcdc01a3dae4d737418611368b44d5bb957a38b77196ec94"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.3/goplaces_0.5.3_darwin_amd64.tar.gz"
      sha256 "88146afd80d91a1c3200570df23c4d33453147d768f2b57118b3370d387dbbbf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.3/goplaces_0.5.3_linux_arm64.tar.gz"
      sha256 "7d7b28772af8f5f54ac676de622065d36c22fea5dd387fb992b9a73b4c3d6775"
    else
      url "https://github.com/openclaw/goplaces/releases/download/v0.5.3/goplaces_0.5.3_linux_amd64.tar.gz"
      sha256 "e35fa2651e99b6bd8e6ad05e6a2acda1e36b96b785dbc16e81ed5e57a039bb32"
    end
  end

  def install
    bin.install "goplaces"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/goplaces --version")
  end
end
