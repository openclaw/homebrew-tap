class Gitcrawl < Formula
  desc "Local GitHub issue and PR archive, search, and clustering"
  homepage "https://github.com/openclaw/gitcrawl"
  version "0.23.0"
  license "MIT"

  head "https://github.com/openclaw/gitcrawl.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.23.0/gitcrawl_0.23.0_darwin_arm64.tar.gz"
      sha256 "8a1ba5e0ea07da5f1c89b6929e396f03b0b78f5f663494c88b24cb23d7689bde"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.23.0/gitcrawl_0.23.0_darwin_amd64.tar.gz"
      sha256 "81d50f2e3dc0d1c907b474282f2828b5215b03ad715de499a11ca4107ca71f65"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.23.0/gitcrawl_0.23.0_linux_arm64.tar.gz"
      sha256 "fe096e561965be277354f203381f81f8bb6306f3b4160e10cee203830d70dd1e"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.23.0/gitcrawl_0.23.0_linux_amd64.tar.gz"
      sha256 "80c43bb8949dbd2ade45cde161adb4da532641e0a9fded2ffa1eed26037a687a"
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
