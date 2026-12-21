class Graincrawl < Formula
  desc "Local-first Granola crawler into SQLite and Markdown"
  homepage "https://github.com/openclaw/graincrawl"
  version "0.4.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.12/graincrawl_0.4.12_darwin_arm64.tar.gz"
      sha256 "0ae137f6b20a101adcacea8ab42796c0f2df1fd9338aa03320cd6cd0831bb7ab"
    else
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.12/graincrawl_0.4.12_darwin_amd64.tar.gz"
      sha256 "0163d9a1098d13515ac950d7a2a9020a527a04c71284e275dcc52348793e3831"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.12/graincrawl_0.4.12_linux_arm64.tar.gz"
      sha256 "a0c2dba39591d99466b1c84a8ab731f1845968a98380312d196ddd7880e813f1"
    else
      url "https://github.com/openclaw/graincrawl/releases/download/v0.4.12/graincrawl_0.4.12_linux_amd64.tar.gz"
      sha256 "0b1e856a32c69dcabcd6bd263877b0437f15370c155e44527fe8652f21e55db5"
    end
  end

  def install
    bin.install "graincrawl"
  end

  test do
    assert_match "\"version\"", shell_output("#{bin}/graincrawl --json version")
  end
end
