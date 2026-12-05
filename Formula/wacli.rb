class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.27.0"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.27.0/wacli_0.27.0_darwin_arm64.tar.gz"
      sha256 "d15b4fdc8013a60202ca6e90c34a3768639c14dbb4c282d7a84400d0322327b5"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.27.0/wacli_0.27.0_darwin_amd64.tar.gz"
      sha256 "a896dbd4c3e50c905732115f490a941debdd9258386f672547584a215e85fa9d"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.27.0/wacli_0.27.0_linux_arm64.tar.gz"
      sha256 "09de1740d88423f0d9efee61511b12b36416597da427edb8e0c77b1b3cf8b590"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.27.0/wacli_0.27.0_linux_amd64.tar.gz"
      sha256 "5ef2b0553c590454acc233fb0cfcd58fb712ece4ed33186ae341d69db877302c"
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
