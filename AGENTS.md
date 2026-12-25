# homebrew-pastegate: agent notes

This repository is the Homebrew tap for [PasteGate](https://github.com/GeiserX/PasteGate). It holds one cask,
`Casks/pastegate.rb`, which installs the signed, notarized release of the app.

## How a release updates the cask

A new PasteGate release changes these lines together in `Casks/pastegate.rb`:

- `version` — the new tag without the `v`.
- `url` — already written as `v#{version}`, so it follows `version`.
- `sha256` — the SHA-256 of that release's `PasteGate-<version>-macos.zip`, taken from the published asset or
  the release's `SHA256SUMS`, never computed from a local build.

## Rules

- The cask installs only a GeiserX/PasteGate release asset. Never point `url` at anything else, and never set
  `sha256` to `:no_check`.
- `uninstall` and `zap` must leave macOS with its own clipboard settings back.
- Every change lands through a pull request with a green `ci-ok`. Never a draft, never a force push.
- Conventional commits. Actions are pinned to a commit SHA. A new job in `ci.yml` goes into the `needs` of
  `ci-ok` and into the results it compares.
- No AI attribution anywhere: no `Co-Authored-By` trailers and no "Generated with" lines.
