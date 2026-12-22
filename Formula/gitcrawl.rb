class Gitcrawl < Formula
  desc "Local GitHub issue and PR archive, search, and clustering"
  homepage "https://github.com/openclaw/gitcrawl"
  version "0.24.1"
  license "MIT"

  head "https://github.com/openclaw/gitcrawl.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.1/gitcrawl_0.24.1_darwin_arm64.tar.gz"
      sha256 "d7406b73e174aa86a049c9d6e93e9a125c265ee3db3981de2998a1e0eb101814"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.1/gitcrawl_0.24.1_darwin_amd64.tar.gz"
      sha256 "a3a60764bada380ff17fd90a3337b85b93b07296a27d405004d9bb5ee437426e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.1/gitcrawl_0.24.1_linux_arm64.tar.gz"
      sha256 "d6016f9095adbfefdc1a9ee98ff4f099835ecc0d978d28ed123a13edaf1395c0"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.1/gitcrawl_0.24.1_linux_amd64.tar.gz"
      sha256 "005c123dbebabf5ebbf530ef72e3ef5655567192a8f81be16746cf15d9f2f531"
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
