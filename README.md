# OpenClaw Homebrew Tap

![Homebrew Tap banner](docs/assets/readme-banner.jpg)

Homebrew tap for shipping OpenClaw CLI tools.

## Install

```bash
brew tap openclaw/tap
```

## Install Packages

```bash
# For example, after reviewing the OCM formula
brew trust --formula openclaw/tap/ocm  # Homebrew 7
brew install openclaw/tap/ocm
```

## Packages

### Formulae

- `autoreview` — Structured code review with local AI command-line tools
- `axorc` — Inspect and automate macOS Accessibility from the shell
- `clawscan` — Agent-skill security scanner harness for ClawHub
- `clawsweeper` — Review committed changes with a local AI command-line tool
- `clawdex` — Local-first address book backed by Markdown
- `crabbox` — Remote Linux test boxes for dirty worktrees and CI hydration
- `crabfleet` — Fleet management CLI for Crabbox workers
- `crawlbar` — macOS menu bar control plane for local-first crawler CLIs
- `discrawl` — Mirror Discord into SQLite and search server history locally
- `gitcrawl` — Local GitHub issue and PR archive, search, and clustering
- `gogcli` — Google CLI for Gmail, Calendar, Drive, Docs, Sheets, and more
- `goplaces` — Go client and CLI for the Google Places API (New)
- `graincrawl` — Local-first Granola crawler into SQLite and Markdown
- `notcrawl` — Local-first Notion crawler into SQLite and normalized Markdown
- `ocm` — Manage isolated OpenClaw environments, runtimes, and services
- `octopool` — Org-authenticated GitHub read relay and gh-compatible cache shim
- `openclaw-facetime` — Native FaceTime audio and call-control helpers for Apple Silicon
- `peekaboo` — Capture macOS screenshots and automate the desktop
- `slacrawl` — Go-based CLI for mirroring Slack workspace data into local SQLite
- `telecrawl` — Telegram Desktop archive CLI with encrypted Git backups
- `wacli` — WhatsApp CLI built on whatsmeow
- `wacrawl` — Read-only WhatsApp Desktop archive CLI

## Update / Uninstall

```bash
brew update
brew upgrade openclaw/tap/ocm
brew uninstall openclaw/tap/ocm
```

## Notes

- Run `brew info openclaw/tap/<name>` for per-tool caveats (permissions, setup steps, etc.).
- Autoreview installs its CLI and skill resources without registering user skills.
  Configure a supported engine separately. Text review uses the packaged Python;
  image review needs a separately managed Python environment containing Pillow.
- ClawSweeper installs the published private package with its original dependency
  lock and a private TruffleHog 3.99.4 scanner. It does not publish to npm, log in,
  or configure a model provider. Configure Codex or OpenClaw separately for reviews;
  `clawsweeper --help` and `clawsweeper --version` do not invoke a provider.
  The installed `libexec/manifest.json` records the release source and file hashes.
  npm dependencies retain their license files; the scanner retains its AGPL-3.0
  license and comes from the [TruffleHog 3.99.4 source](https://github.com/trufflesecurity/trufflehog/tree/v3.99.4).
- OCM supports macOS Apple Silicon/Intel and Linux x86_64. Install with
  `brew install openclaw/tap/ocm` and update with `brew upgrade openclaw/tap/ocm`,
  not `ocm self update`, which refuses to replace Homebrew-managed binaries.

## Maintainers

### Local validation and code layout

The automation uses Python's standard library and Homebrew's Ruby tooling:

```bash
python3 -B -m unittest discover -s tests -v
brew style Formula/*.rb
brew ruby tests/test_ocm_platforms.rb
brew ruby tests/test_crabbox_install.rb
# With an extracted, checksum-verified agent-skills release:
brew ruby tests/test_autoreview_install.rb /path/to/release-source
# On a disposable runner: provision Homebrew test gems, then use a private prefix:
brew install-bundler-gems --add-groups=formula_test
brew ruby tests/test_clawsweeper_install.rb
```

`update_formula.py` owns command validation, downloads, source-tag verification and
file writes. `formula_text.py` parses and renders formula text without network or
filesystem access. `reconcile_formulae.py` discovers release drift and invokes the
updater. These scripts live in `.github/scripts/`; formula-specific installation
behavior stays in `Formula/*.rb`.

All macOS workflows use the Apple Silicon `xcode-27` runner. Intel install
smokes run under Rosetta with Homebrew 6.0.22 in a temporary prefix (Homebrew 7
removed its Intel macOS Ruby runtime);
the setup script is restricted to disposable GitHub-hosted runners.

### Release dispatch

Formula updates have two automated paths. Source-repository release workflows dispatch
`Update Formula` for immediate updates. That workflow accepts a Homebrew formula token, a semantic release tag, and a
GitHub repository in `owner/repo` form. Optional artifact inputs must resolve to HTTPS release
assets and may use only the placeholders documented by the workflow. Downloads use a 30-second
socket inactivity timeout and stream archive bytes without imposing a size limit. This timeout
bounds stalled socket operations, not the total duration of a progressing download.
Every redirect destination is validated before it is requested: HTTPS is required, and
credentials and fragments are rejected. Relative HTTPS redirects remain supported. This
does not impose a public-only host policy: private, localhost, and numeric host spellings
such as `127.1`, `2130706433`, and `0x7f000001` remain allowed, subject to normal TLS
certificate verification. DNS/IP restrictions are outside this download contract.

**Crabbox uses the ordinary four-target `assets` handoff after publication.** The
[Crabbox release process](https://github.com/openclaw/crabbox/blob/main/docs/RELEASING.md)
completes its prepublication checks, including native proof, before publishing. Publication
establishes tap eligibility: the operator explicitly dispatches `Update Formula` with the tag and
four published archive names/hashes. The updater downloads and hashes all four canonical GitHub
release assets before writing, preserves maintained formula content, and succeeds when already
current. Reconciliation is an independent fallback for stable published releases. Retry a failed tap
handoff on its own; do not rebuild or republish to retry Homebrew.

Crabbox releases with native JJ support install the helper, its build receipt,
notice text, and attribution report beside the CLI. The complete companion bundle
is required when any member is present; older releases without companions retain
their existing installation layout. Releases containing `crabbox-runtime/` install
the entire directory beside the CLI in its keg, preserving both runtime binaries
and their manifest; older archives without a runtime pack remain supported.

Public native and proxy-only Go-install smokes remain required independent channel health checks,
not an additional approval gate for the tap. Installed-Homebrew smoke follows the update.
Crabbox's obsolete `verified-hashes-v1` write mode fails with guidance to use ordinary `assets`;
caller-supplied hashes without public downloads cannot update that formula. Its read-only
`--verify-source-tag-only` check still accepts the complete verified-hash input set without writing.

Existing `Formula/*.rb` files own each tool's caveats and install instructions. The updater
preserves that content while changing release metadata. In legacy multi-target mode, a supplied
`linux_url` refreshes both the matching GitHub source-archive URL and its checksum. Maintain
formula-specific content here rather than in an upstream release workflow. Newly generated
formulae remain in memory until all required checksum downloads and rendering succeed, so
failed creation leaves no placeholder file. Combined formula/cask updates also finish
all downloads and rendering before writing either file, so a missing or invalid cask
leaves the formula unchanged.
For Gitcrawl, see the [configuration reference](https://gitcrawl.sh/configuration/)
and [gh shim migration to Octopool](https://gitcrawl.sh/gh-shim/).

### Reconciliation

`Reconcile Formulae` is the self-healing fallback for formulae. Every three hours
it derives each source repository from the formula's GitHub `homepage`, compares the formula with that repository's latest
stable published release, and runs the same updater and checksum-download logic when the release is
newer. Formulae with an explicit `livecheck` `skip` are reported with their reason and retain their last supported version. The retired `crabfleet` fleet-management CLI stays at 0.3.1; the Linux desktop connector introduced in 0.4.0 is a different program. Invalid formula metadata is reported and skipped so later formulae are still inspected.
Resource URLs are excluded from release inference, including resources from the same
source repository; their pinned versions and checksums remain unchanged.
ClawSweeper therefore skips automatic reconciliation: update its immutable envelope,
locked npm resources, scanner pins, and provenance test together, then qualify the
checked-out formula on macOS and Linux. Do not use the generic `Update Formula`
workflow for this coordinated update. Its install smoke uses an isolated prefix,
HOME and npm cache/config; it checks installed bytes, dependency versions, scanner
identity, help and version, then removes only that private installation. This is
not a provider/model review or a Homebrew upgrade/uninstall qualification.
It never downgrades, skips drafts and prereleases, and makes no commit when every formula is
current. Manual reconciles default to dry-run. Enter one formula name or `*` for the whole tap.
On the command line, omit `--formula` for the whole tap. An explicit blank `--formula` or
`--root` is an error. Omit unused updater options instead of supplying blank values. The reconciler reads public
release metadata and publishes PRs with this tap's own `GITHUB_TOKEN`; it needs no cross-repository token or
other external credential. The dispatch path remains the preferred low-latency path.

OCM uses reconciliation directly: its three Rust-target archives are discovered from the
formula, without a cross-repository dispatch token or a Linux ARM64 artifact. Installation
preserves the published executable bytes, including the macOS Developer ID signature.
Changes to the OCM formula or its updater run installed-Homebrew tests on macOS ARM64,
macOS x86_64 under Rosetta, and Linux x86_64, using the checked-out formula rather than the public tap.

CrawlBar formula updates also audit, install, and test the checked-out formula on Apple Silicon, using Rosetta for Intel coverage and verifying that both signed executable payloads stay unchanged.

Pull requests and updates to `main` run the automation tests and validate Ruby syntax
and Homebrew style for every formula and cask. Superseded pull-request validation runs
are canceled, while main-branch checks finish independently. On disposable runners, CI verifies the local tap checkout matches the tested commit
before trusting it and loading every formula on every Homebrew OS/architecture combination,
including unsupported installation targets. Formulae must always define a URL; use an architecture
requirement to reject unsupported installs rather than leaving platform metadata empty.

### Asset handoff contracts

Fleet release workflows use the optional `assets` JSON contract: exactly one `name` and `sha256`
for either the `darwin_amd64`/`darwin_arm64` pair or all four Darwin/Linux amd64/arm64 targets.
Partial pairs and other target sets are rejected. The updater renders those names and hashes
verbatim, downloads every supplied public release asset, and refuses to commit on any digest mismatch.
Darwin pairs require a macOS-only formula and use top-level architecture conditionals so metadata
remains loadable on Linux. Existing macOS requirements and installation instructions are preserved;
new formulae declare `depends_on :macos`. Reconciliation follows both architecture URLs on later releases.
Legacy multi-target updates preserve smaller target inventories and resources, but reject unrecognized
primary release assets before downloading or writing. Custom target names need `target_aliases`. Omitting
`assets` preserves the legacy template and filename-guessing behavior for older callers.

Other four-target binary releases can use the workflow's `verified-hashes-v1` contract. Supply all four
canonical target SHA-256 inputs, `source_tag_object`, `source_tag_commit`, and `request_id` with an
explicit `{target}` artifact template. This mode requires an existing formula, checks that the live
source ref is the supplied annotated tag object and peeled commit, renders the target URL/checksum
pairs as literal release URLs directly from the supplied hashes, and never downloads release assets to recompute them.
Literal URLs also let Homebrew infer the version when the formula omits a redundant explicit version line.
Partial or mixed legacy/verified input sets fail closed. The source repository remains responsible
for verifying the public release bytes immediately before dispatch and again after the tap update,
including its clean downstream Homebrew install proof. Each source-tag `git fetch` and
`git ls-remote` verification has a 60-second deadline and aborts the update on timeout.

Both publishers preserve validated output on immutable `automation/tap/` branches and
use normal, expected-head squash merges. They never force-push or rebase generated
formulae onto a different source base. A pending publisher PR blocks later generation
until an operator resolves it, so unmerged payload is not overwritten.

Automatic merging requires an active, bypass-free strict status rule for
`Publication merge admission`, bound to GitHub Actions (App ID 15368), plus non-fast-forward protection. An operator
with rule access must verify the bypass-free activation. Runtime metadata checks reject
exposed bypasses; omitted bypass metadata is GitHub redaction, not proof of its absence.
The workflow does not request administration permission. The trusted
`workflow_run` gate follows completed `CI` pull-request runs, checking out its
own pinned default-branch workflow SHA with persisted credentials disabled.
Neither its workflow nor its Python code comes from the candidate. GitHub's run
metadata supplies the PR number and head SHA; no candidate artifacts are read.
The live PR must still be open, have its head and base in this repository, target
main, and have the run's head SHA. CI's conclusion does not affect this metadata
admission. Fork PRs receive no admission status: a maintainer must review and
re-push their commits to a branch in this repository and open a same-repository
PR. Re-run `CI` on its current head to retry admission; an obsolete run never
admits a newer head. The gate must already exist on the default branch before
GitHub delivers `workflow_run`, so its initial installation needs an operator to
resolve the existing required-status bootstrap outside this workflow. Valid events receive a neutral, commit-wide admission status; obsolete
events write no status. The publisher alone validates its payload, source base and
provenance, then posts the same status before normal merging. Missing or
inaccessible rules leave a visible PR and fail publication. Pull-request CI created
with `GITHUB_TOKEN` may require approval; the publisher does not claim those checks ran.

Each successful verified dispatch leaves one squash commit whose sole parent is the
dispatched tap base, including when the formula is already current. A bounded latest
receipt at `.github/formula-handoffs/<formula>.json` makes that no-op handoff reviewable.
It binds the request, source tag, dispatch base, run attempt and formula blob. The workflow
revalidates the public source tag without credentials immediately before merging and
after verifying the actual merge parent, complete payload tree and current default tip.
If the base advances, regeneration is required. A failed post-merge check may already
have published a commit; the workflow never reports that outcome as success.

Verified run titles are `Update <formula> for <tag> (request-id=<id>;
source-tag-object=<object>; source-tag-commit=<commit>)`. A changed formula commit records
`Source-Repository`, `Source-Tag-Object`, `Source-Tag-Commit`, and `Request-ID` trailers so callers
can bind the protected workflow run, resulting tap commit, and formula bytes to one handoff.
