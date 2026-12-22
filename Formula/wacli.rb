class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.30.2"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.2/wacli_0.30.2_darwin_arm64.tar.gz"
      sha256 "f15717e7df5bb6df47b5c776309520d94fb68c9499508c910bcb833359a72a9b"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.2/wacli_0.30.2_darwin_amd64.tar.gz"
      sha256 "4ad7e634065787c9d61b1d7b04034a5ac810bd62532df7663fa749054fb492b8"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.2/wacli_0.30.2_linux_arm64.tar.gz"
      sha256 "9f97760b4b1774a4e71f288935a4ca9c273d3dfe4532d3061a9fa00abfa2d0c6"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.30.2/wacli_0.30.2_linux_amd64.tar.gz"
      sha256 "ed26391b6f7629e953e608c9243eff142f86c3fce0c2c5533afb673637cb60f3"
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
