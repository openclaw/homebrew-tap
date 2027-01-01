class Gitcrawl < Formula
  desc "Local GitHub issue and PR archive, search, and clustering"
  homepage "https://github.com/openclaw/gitcrawl"
  version "0.24.3"
  license "MIT"

  head "https://github.com/openclaw/gitcrawl.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.3/gitcrawl_0.24.3_darwin_arm64.tar.gz"
      sha256 "026f97e1e001cbe50ef987a178d3b27ad94bab39c3e4ecea62ddf8f53d6a74ed"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.3/gitcrawl_0.24.3_darwin_amd64.tar.gz"
      sha256 "7aec70b58d019781dd35168db59f5903bc847b916ce85eb1e51ad89c96ec354a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.3/gitcrawl_0.24.3_linux_arm64.tar.gz"
      sha256 "6c372e5341c273a6fb909b90180ec7657def68be6dadfea1dea48bfd1bf6a8c6"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.3/gitcrawl_0.24.3_linux_amd64.tar.gz"
      sha256 "9799fc74a5fa05151fc2e04451c4dc256ad870a0896fe89f8af8ef894c1c0b33"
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
