class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.31.0"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.31.0/wacli_0.31.0_darwin_arm64.tar.gz"
      sha256 "94210577de74639d34f463d84adc44b07d9b75c46043a981efbe70d2a39a275e"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.31.0/wacli_0.31.0_darwin_amd64.tar.gz"
      sha256 "8f721f86a4b2425ac6636539a8c7b805c8436b59d73ef69dc2f29e344763610c"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.31.0/wacli_0.31.0_linux_arm64.tar.gz"
      sha256 "0ab1108db10bb32c0e4e2d92766e4914b99958c634c2baa0276531f1aad4ec23"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.31.0/wacli_0.31.0_linux_amd64.tar.gz"
      sha256 "fc6cda6e09caa11512effd121388ea5395c5d54a748c0798a4dbe4704a83260d"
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
