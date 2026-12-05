class Graincrawl < Formula
  desc "Local-first Granola crawler into SQLite and Markdown"
  homepage "https://github.com/openclaw/graincrawl"
  version "0.4.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.11/graincrawl_0.4.11_darwin_arm64.tar.gz"
      sha256 "ae0463006a17cdf006314b9e459598f04e73a93988acf1c988fb7b2ff59a1192"
    else
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.11/graincrawl_0.4.11_darwin_amd64.tar.gz"
      sha256 "a2325388e7812b33a64f97431676809cf4a2434278d1c2d72c8a920a91a76a11"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.11/graincrawl_0.4.11_linux_arm64.tar.gz"
      sha256 "03e756effdf2634fc0cd901ba232f2b85c77e926de21a18596e687a2a35acd70"
    else
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.11/graincrawl_0.4.11_linux_amd64.tar.gz"
      sha256 "cfb78c4652f28895d725d5ba116a613a984b17765faac08ca94a1a8549c82495"
    end
  end

  def install
    bin.install "graincrawl"
  end

  test do
    assert_match "\"version\"", shell_output("#{bin}/graincrawl --json version")
  end
end
