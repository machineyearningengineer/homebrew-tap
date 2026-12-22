# Homebrew Tap

Homebrew tap for machineyearningengineer CLI tools.

## Install `rdrop`

```bash
brew tap machineyearningengineer/tap
brew install rdrop
```

Upgrade later with:

```bash
brew update
brew upgrade rdrop
```

## Install `job-harness`

```bash
brew install machineyearningengineer/tap/job-harness          # jh CLI (macOS and Linux)
brew install --cask machineyearningengineer/tap/job-harness-desktop   # desktop app (macOS)
```

The desktop app is not signed with an Apple Developer ID. The first time, right-click it in
/Applications and choose Open, or run `xattr -d com.apple.quarantine "/Applications/Job Harness.app"`.

## Formulae and casks

| Name | Type | Description |
| --- | --- | --- |
| `rdrop` | Formula | Find, review and organize Raindrop bookmarks from a shell or agent |
| `job-harness-desktop` | Cask | Job Harness desktop app (macOS, unsigned) |
| `job-harness` | Formula | Local-first job search ledger and MCP server; installs `jh` and `job-harness` from prebuilt release binaries |

## Maintenance

Formula files live in `Formula/`, casks in `Casks/`.

`job-harness` needs no manual bumps: its release workflow rewrites `version` and every
`sha256 "..." # <target>` line in `Formula/job-harness.rb` (and `Casks/job-harness-desktop.rb`)
from the release's `SHA256SUMS`, then pushes to `main` with a deploy key scoped to this
repository. Keep the trailing `# <target>` comments; they are how it finds each checksum.

`browser-relay` has no formula until Browser Relay publishes its first release.
`.github/workflows/update-browser-relay.yml` checks every four hours. For a new stable release
it checks `SHA256SUMS.txt` against GitHub's digest of each archive, refuses a downgrade or a
changed release, and fills the reviewed template `.github/templates/browser-relay.rb.in` with
the version and digests; nothing from the release runs. A read-only macOS job installs and
tests that formula, and only then does a second job push it to `main`. Run it by hand after a
release to publish the formula at once. Change the formula itself in the template.

For a new `raindrop-cli` release:

1. Update `Formula/rdrop.rb` with the new tag URL.
2. Update the `sha256` for the source archive.
3. Run `brew install --build-from-source machineyearningengineer/tap/rdrop` after the tap update is available, then `brew test rdrop`.
4. Commit and push the formula update.
