cask "haex-vault" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.2.3"
  sha256 arm:   "616e4b84b52e69d64063b885add73226392849be66f4de9d7319234de5b6ce7e",
         intel: "137f5765f8a191f0d785ec28e772ece912ea2328d3366e2cde5f10e6f7299c38"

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
