cask "haex-vault" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.2.2"
  sha256 arm:   "b388cf3728fcd06a701aabd5abd0bc8a01e5fafde2d5d5145480eea91b338be9",
         intel: "f2ac3c74e34e84fe3b1b9311f5a2f367780e90f86a7cf9606f4c7e946505ca0e"

  url "https://github.com/haex-space/haex-vault/releases/download/v#{version}/haexvault-#{version}-macos-#{arch}.dmg",
      verified: "github.com/haex-space/haex-vault/"
  name "HaexVault"
  desc "Build once. Run everywhere. Sync automatically"
  homepage "https://haex.space"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: ">= :catalina"

  app "HaexVault.app"

  zap trash: [
    "~/Library/Application Support/space.haex.vault",
    "~/Library/Caches/space.haex.vault",
    "~/Library/Preferences/space.haex.vault.plist",
    "~/Library/Saved Application State/space.haex.vault.savedState",
    "~/Library/WebKit/space.haex.vault",
  ]
end
