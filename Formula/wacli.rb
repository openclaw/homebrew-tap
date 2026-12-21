class Wacli < Formula
  desc "WhatsApp CLI built on whatsmeow"
  homepage "https://github.com/openclaw/wacli"
  version "0.29.0"
  license "MIT"
  version_scheme 1
  head "https://github.com/openclaw/wacli.git", branch: "main"

  depends_on "go" => :build if build.head?

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/wacli/releases/download/v0.29.0/wacli_0.29.0_darwin_arm64.tar.gz"
      sha256 "133f8b6491fa23158a98dc3fffd7e380041c00342b270e3f13e19a4379f40b8e"
    end

    if Hardware::CPU.intel?
      url "https://github.com/openclaw/wacli/releases/download/v0.29.0/wacli_0.29.0_darwin_amd64.tar.gz"
      sha256 "4ce1fef39f723e41fc1e42001bd389625101b5d2ace49c101dcb545f13c3c076"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.29.0/wacli_0.29.0_linux_arm64.tar.gz"
      sha256 "c2a217ddd48ff4bf5ff4b23abe42253450fcdfe089616ff41cae0d835f301b35"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/wacli/releases/download/v0.29.0/wacli_0.29.0_linux_amd64.tar.gz"
      sha256 "0db1ea0f869b10d89c4b44cbebf077545c518799d42978c44c5ae75857540ee4"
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
