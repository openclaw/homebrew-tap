# Changelog

## Unreleased

- Schedule routine GitHub Actions updates weekly with a seven-day cooldown.

- Reject blank reconciliation and update options before scanning or writing formulae. Use `*` for an all-formula manual dispatch.
- Trust the checked-out OCM formula on disposable Homebrew 7 runners and document the per-formula trust step.

- Use CodeQL Action 4.39.7 for the upstream fix to token redaction in debug artifacts.

- Update CrawlBar to 0.6.1 with verified Apple Silicon and Intel release archives.

- Trust the checked-out CrawlBar formula on disposable Homebrew 7 smoke runners before auditing and installing it.

- Restore publication admission after pull-request CI using a trusted default-branch workflow, leaving fork admission to maintainer re-pushes.

- Publish validated formula updates through immutable pull requests with strict source freshness and verified-handoff receipts.

- Retain the platform timeout for CodeQL instead of imposing a shorter scan budget.

- Scan main daily with CodeQL while preserving pull request and manual scans and the existing formula validation gates.

- Add ClawSweeper 0.3.2 from its immutable release envelope with locked npm resources, a private pinned scanner, and provider-free macOS/Linux install tests.
- Add Autoreview 0.6.0 from its immutable source release, retaining skill resources and helper fingerprints without changing user skill registrations.
- Move macOS CI and automation to macOS 27, preserving Intel install coverage through Rosetta and matching Intel Homebrew.
- Run CrawlBar's Gatekeeper and notarization checks outside Homebrew 7's test sandbox, which blocks Gatekeeper's system services.
- Honor formula livecheck skips during reconciliation and retain the retired Crabfleet CLI at its last supported release.

- Update AXorcist to 0.2.0 with raw-input and parser fixes and architecture-specific signed macOS downloads.

- Preserve automatic updates after Homebrew formats architecture-specific URL/checksum pairs, and render aligned pairs directly.

- Update CrawlBar to 0.6.0 with smaller signed, notarized downloads for Apple Silicon and Intel Macs.

- Restore explicit single-archive updates after a macOS formula has switched to architecture-specific archives.

- Accept complete macOS architecture asset pairs while preserving four-platform handoffs, maintained formula content, and automatic reconciliation.

- Install Crabbox runtime packs beside the CLI while preserving legacy archives and optional native JJ companions. [PR](https://github.com/openclaw/homebrew-tap/pull/61)

- Install complete native JJ companion bundles from Crabbox releases while preserving legacy releases without companions. [PR](https://github.com/openclaw/homebrew-tap/pull/59)

- Restore the updater's `verified-hashes-v1` trust marker so pinned source-release handoffs recognize the contract after the parser refactor.

- Keep verified-hash release URLs literal so formulae can infer their version without a circular `#{version}` reference.

- Install goplaces 0.4.11 through a Formula instead of the retired Cask, preserving published binary bytes and quarantine; record verified handoff provenance even when a formula is already current.

**Highlights:** Restore normal tap installation for every package, install OCM and Peekaboo, and recover release updates without publishing partial formulae.

- Preserve both files when a combined formula/cask update fails during input validation, download, or rendering.
- Keep formula resources out of reconciliation's release inference so independently pinned resource assets do not block package updates.
- Fix `brew tap openclaw/tap` rejecting the entire tap when validating OCM on Linux ARM64; retain the Linux x86_64 installation requirement and validate all Homebrew platforms in CI; thanks @jandubois.
- Update OCM to v0.2.45 for macOS ARM64/Intel and Linux x86_64, including environment artifact exports, stopped-session recovery, environment-variable UI paths, and safer environment roots. Preserve signed release binaries; use `brew upgrade openclaw/tap/ocm`.
- Add the Peekaboo universal macOS formula, update it to 4.3.2, and match its v4 help header in the installed smoke test.
- Remove the deprecated Goplaces postflight hook, preserving quarantine on signed, notarized binaries and eliminating Homebrew's warning; thanks @karbo-hub.
- Validate every checksum-download redirect before following it, rejecting HTTPS downgrades, credentials, and fragments while preserving the existing host contract; thanks @SebTardif.
- Automatically reconcile formulae with their latest stable source releases every three hours without downgrading or selecting drafts and prereleases.
- Reject unrecognized release assets before partial updates while preserving smaller legacy target inventories and resources; thanks @SebTardif.
- Keep Linux source-archive URLs and checksums in sync during multi-target updates; thanks @SebTardif.
- Leave no zero-checksum formula behind when a new formula download fails; thanks @SebTardif.
- Keep release URLs and checksums synchronized when a formula places its explicit version between them, and preserve the formula if any OCM archive download fails.
- Keep reconciling later formulae when an artifact template is invalid; thanks @SebTardif.
- Fail stalled formula and cask downloads with a 30-second socket timeout; thanks @SebTardif.
- Stop stalled source-tag Git fetches and lookups after 60 seconds; thanks @SebTardif.
- Update the `slacrawl` formula to 0.8.7 with verified macOS and Linux archives for Intel and ARM.
- Update `axorc` to 0.1.10 with the signed, notarized universal macOS archive.
- Update the `goplaces` cask to 0.4.9 with the `--radius` alias and signed, notarized macOS binaries.
- Preserve formula-owned install instructions and caveats while accepting exact four-platform release asset inventories and verified source-tag provenance.
- Align Crabbox tap updates with published releases and downloaded checksums, with reconciliation as a recovery path.
- Validate release-dispatch inputs and require protected-default-branch execution for formula automation.
- Correct Gitcrawl configuration paths and direct GitHub shim users to Octopool.
- Provide Homebrew formulae for axorc, clawscan, clawdex, crabbox, crabfleet, crawlbar, discrawl, gitcrawl, gogcli, graincrawl, notcrawl, octopool, slacrawl, telecrawl, wacli, and wacrawl, plus the Goplaces cask.
