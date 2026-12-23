#!/usr/bin/env bash
# Writes the cask for one haex-vault release. The release workflow of haex-vault renders the same cask
# for a release candidate to test it before the release is published (haex-vault spec 124), so this
# script is the only place the cask is written.
#
#   scripts/render-cask.sh <version> <sha256 of the aarch64 .dmg> <sha256 of the x86_64 .dmg> [<out file>]
#
# <out file> defaults to Casks/haex-vault.rb next to this script's folder.
set -euo pipefail

if [ $# -lt 3 ] || [ $# -gt 4 ]; then
    echo "usage: $0 <version> <arm sha256> <intel sha256> [<out file>]" >&2
    exit 2
fi
version=$1
arm_sha=$2
intel_sha=$3
out=${4:-"$(cd "$(dirname "$0")/.." && pwd)/Casks/haex-vault.rb"}

if ! [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "version '$version' is not MAJOR.MINOR.PATCH (no leading v)" >&2
    exit 2
fi
for sha in "$arm_sha" "$intel_sha"; do
    if ! [[ $sha =~ ^[0-9a-f]{64}$ ]]; then
        echo "'$sha' is not a SHA-256 in lower-case hex" >&2
        exit 2
    fi
done

# No `depends_on macos:`: the app runs on 10.15 and later, and Homebrew refuses a cask that names a macOS
# version it has dropped itself.
mkdir -p "$(dirname "$out")"
cat > "$out" << EOF
cask "haex-vault" do
  arch arm: "aarch64", intel: "x86_64"

  version "$version"
  sha256 arm:   "$arm_sha",
         intel: "$intel_sha"

  url "https://github.com/haex-space/haex-vault/releases/download/v#{version}/haexvault-#{version}-macos-#{arch}.dmg"
  name "HaexVault"
  desc "Build once. Run everywhere. Sync automatically"
  homepage "https://haex.space"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false

  app "HaexVault.app"

  zap trash: [
    "~/Library/Application Support/space.haex.vault",
    "~/Library/Caches/space.haex.vault",
    "~/Library/Preferences/space.haex.vault.plist",
    "~/Library/Saved Application State/space.haex.vault.savedState",
    "~/Library/WebKit/space.haex.vault",
  ]
end
EOF
echo "wrote $out for $version"
