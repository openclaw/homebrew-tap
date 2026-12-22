class Gitcrawl < Formula
  desc "Local GitHub issue and PR archive, search, and clustering"
  homepage "https://github.com/openclaw/gitcrawl"
  version "0.24.0"
  license "MIT"

  head "https://github.com/openclaw/gitcrawl.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.0/gitcrawl_0.24.0_darwin_arm64.tar.gz"
      sha256 "122ab29f88437f426d5305fa9b507b72ae0682fedf155b79451fade3ee8d618e"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.0/gitcrawl_0.24.0_darwin_amd64.tar.gz"
      sha256 "e52495456a9026bc54eac2b0b6515527f0725824e65a47440edab218783eb71d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.0/gitcrawl_0.24.0_linux_arm64.tar.gz"
      sha256 "471551f441114d038a9b4ed8635011d0bbcfc31264286a451e542023c6ee44ad"
    else
      url "https://github.com/openclaw/gitcrawl/releases/download/v0.24.0/gitcrawl_0.24.0_linux_amd64.tar.gz"
      sha256 "490124aae1b00bda9d2cabd1b668f1231643c50ad181c7ee4651a70e1ca6fcf0"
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
