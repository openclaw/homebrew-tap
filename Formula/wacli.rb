class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.30.0"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.0/wacli_0.30.0_darwin_arm64.tar.gz"
      sha256 "54258a0ed8f84290d17464c98702069bd148b38b6ea2abb83ea3da6fab9e42fc"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.0/wacli_0.30.0_darwin_amd64.tar.gz"
      sha256 "fcacc4dc05d79a533edee7a4c58cdb537c6c3afdaf0682093d314f548e113b01"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.0/wacli_0.30.0_linux_arm64.tar.gz"
      sha256 "d21177ef77976291c26f21d96d453e222bd94821bb410788068d1e4f51281034"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.0/wacli_0.30.0_linux_amd64.tar.gz"
      sha256 "c57fe90037b80b9add0e293a94a4d1398b671308569a4d0b316f26f5fe08c058"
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
