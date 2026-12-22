class Gitcrawl < Formula
  desc "Local GitHub issue and PR archive, search, and clustering"
  homepage "https://github.com/openclaw/gitcrawl"
  version "0.24.2"
  license "MIT"

  head "https://github.com/openclaw/gitcrawl.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.2/gitcrawl_0.24.2_darwin_arm64.tar.gz"
      sha256 "4e685a670393c20e6bb6ecf246ac3c62e5ce418bc141b503799732dec7896bfb"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.2/gitcrawl_0.24.2_darwin_amd64.tar.gz"
      sha256 "a53aec643a723b2a90006207a804051bcf2b7846cfcb3f9e8e201484328881e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.2/gitcrawl_0.24.2_linux_arm64.tar.gz"
      sha256 "33bf884c5f8bc73c511339d9222d884beaefa294a2e7d4ec7eee4b5fbacae216"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.2/gitcrawl_0.24.2_linux_amd64.tar.gz"
      sha256 "89ccf3bfacbd12a47faa8f81005196a9b89b2a5e2c757c0ac593b788ab5c6a81"
    end
  end

  depends_on "go" => :build if build.head?

  def install
    if build.head?
      ldflags = "-s -w -X github.com/openclaw/gitcrawl/internal/cli.version=#{version}"
      system "go", "build", *std_go_args(output: bin/"gitcrawl", ldflags: ldflags), "./cmd/gitcrawl"
    else
      bin.install "gitcrawl"
    end
  end

  def caveats
    <<~EOS
      gitcrawl fresh defaults:
      macOS:
        ~/Library/Application Support/gitcrawl/ (config, database, vectors, logs)
        ~/Library/Caches/gitcrawl/ (cache)
      Linux:
        ${XDG_CONFIG_HOME:-~/.config}/gitcrawl/ (config)
        ${XDG_DATA_HOME:-~/.local/share}/gitcrawl/ (database, vectors)
        ${XDG_CACHE_HOME:-~/.cache}/gitcrawl/ (cache)
        ${XDG_STATE_HOME:-~/.local/state}/gitcrawl/ (logs)

      Absolute XDG overrides are honored on macOS too. Existing legacy paths
      may still be reused; explicit or configured paths can differ.
      See https://gitcrawl.sh/configuration/ for details.
      Run gitcrawl doctor --json for active config and database paths.

      Gitcrawl's gh compatibility shim has moved to Octopool.
      Keep your existing gh/Octopool setup; do not symlink Gitcrawl as gh.
      See https://gitcrawl.sh/gh-shim/ for migration details.
    EOS
  end

  test do
    assert_match build.head? ? "HEAD" : version.to_s, shell_output("#{bin}/gitcrawl --version")
  end
end
