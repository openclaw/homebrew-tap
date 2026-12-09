class Gitcrawl < Formula
  desc "Local GitHub issue and PR archive, search, and clustering"
  homepage "https://github.com/openclaw/gitcrawl"
  version "0.22.0"
  license "MIT"

  head "https://github.com/openclaw/gitcrawl.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.22.0/gitcrawl_0.22.0_darwin_arm64.tar.gz"
      sha256 "caadf7d82a4b2b70eb2f456d08affc9e4ee598d3443f596903c44769796da648"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.22.0/gitcrawl_0.22.0_darwin_amd64.tar.gz"
      sha256 "9c4b6c3e2b6409531139944c486b54dc30f3628cdd4039aaea2afa0a06f0e836"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.22.0/gitcrawl_0.22.0_linux_arm64.tar.gz"
      sha256 "1b46bee15c811aaf2e190883af16c9ca1c69e0eb1246d86a3b2a048a0facd0a3"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.22.0/gitcrawl_0.22.0_linux_amd64.tar.gz"
      sha256 "5818eef971a72cfee158eac6ba8e3a926150240cde5216163e8cfb3a32420656"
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
