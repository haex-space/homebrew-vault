# homebrew-vault

Homebrew tap for [HaexVault](https://haex.space).

## Install

```sh
brew install --cask haex-space/vault/haex-vault
```

The full name adds this tap and trusts this one cask. Homebrew 6 and later
refuse the short name `haex-vault` until the cask is
[trusted](https://docs.brew.sh/Tap-Trust).

## Update

```sh
brew upgrade --cask haex-vault
```

## How it stays current

`scripts/render-cask.sh <version> <arm sha256> <intel sha256>` writes
`Casks/haex-vault.rb`; nothing else writes the cask.

`.github/workflows/sync-cask.yml` reads the latest release of
[haex-space/haex-vault](https://github.com/haex-space/haex-vault), hashes its
`haexvault-<version>-macos-aarch64.dmg` and `-macos-x86_64.dmg` and renders the
cask with them. haex-vault's release workflow dispatches it right after a
release is published; a cron every 30 minutes is the fallback, and the
**Sync Cask** workflow's *Run workflow* button starts it by hand.

Before haex-vault publishes a release, its release workflow renders the cask
for the release candidate with the same script and installs it on macOS, so a
cask that does not install never reaches users (haex-vault spec 124).

The workflow runs entirely inside this repo and uses the auto-provisioned
`GITHUB_TOKEN` to push back.
