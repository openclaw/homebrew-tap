class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.28.0"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.28.0/wacli_0.28.0_darwin_arm64.tar.gz"
      sha256 "98ecb5ac8dfd7c12cc62d4ced25e15f43feac60df3b4e654646bd23b94eadec3"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.28.0/wacli_0.28.0_darwin_amd64.tar.gz"
      sha256 "0baa5e997cf5beb301379ec4423eacdfa9a70d383d4bc76ffb06301028cef60a"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.28.0/wacli_0.28.0_linux_arm64.tar.gz"
      sha256 "3cd1781b70980b78e0f1086b11fed28db6193311870ccf1118520a6d87ee1521"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.28.0/wacli_0.28.0_linux_amd64.tar.gz"
      sha256 "cda688e7381c047c7cb2d4ad1dcedb8f52c91ad3086ea8a5f3a7a2ba77f01e1d"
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
