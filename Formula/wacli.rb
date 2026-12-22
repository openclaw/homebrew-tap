class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.30.1"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.1/wacli_0.30.1_darwin_arm64.tar.gz"
      sha256 "62940458da81a8cc7fb6cda41ec77b68b1daf2a2a55e7937524ca55e2a9058ac"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.1/wacli_0.30.1_darwin_amd64.tar.gz"
      sha256 "59b5b02d6ad388955051ecfccf7602efb4373c1f354976428e92e4a41b659d0e"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.1/wacli_0.30.1_linux_arm64.tar.gz"
      sha256 "80ecc97a32a9b3659d5cd48bbcaeb0c09693c1e7de2067fbf07314c85aa590d5"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.1/wacli_0.30.1_linux_amd64.tar.gz"
      sha256 "8c0a837ab48f40bf879bae9ea7625c1247ac6b109ab82ad9d8b66b5457f6bcbc"
    end
  end

  def install
    if File.exist?("wacli")
      bin.install "wacli"
    else
      ldflags = "-s -w -X main.version=#{version}"
      # GCC 15+ with glibc 2.42+ treats missing-braces in Go's runtime/cgo as errors.
      # See: https://github.com/steipete/wacli/pull/8
      ENV["CGO_ENABLED"] = "1"
      ENV.append "CGO_CFLAGS", "-Wno-error=missing-braces"
      system "go", "build", "-tags", "sqlite_fts5", *std_go_args(ldflags: ldflags), "./cmd/wacli"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wacli --version")
    assert_match "FTS5", shell_output("#{bin}/wacli doctor")
  end
end
