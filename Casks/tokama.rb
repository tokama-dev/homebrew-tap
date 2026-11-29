cask "tokama" do
  arch arm: "arm64"

  version "0.1.0"
  # Placeholder, not a real checksum: copy version and sha256 from the release job summary
  # (the sha256 is the Tokama-<version>-arm64.dmg line of the release's SHA256SUMS.txt). Do not use :no_check.
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://updates.tokama.dev/mac/Tokama-#{version}-#{arch}.dmg"
  name "Tokama"
  desc "Desktop companion that runs AI agents on code tasks, following your templates"
  homepage "https://tokama.dev/"

  livecheck do
    url "https://updates.tokama.dev/mac/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tokama.app"

  uninstall quit: "dev.tokama.app"

  zap trash: [
    "~/.tokama",
    "~/Library/Application Support/Tokama",
    "~/Library/Caches/dev.tokama.app",
    "~/Library/Caches/dev.tokama.app.ShipIt",
    "~/Library/Caches/tokama-updater",
    "~/Library/HTTPStorages/dev.tokama.app",
    "~/Library/Logs/Tokama",
    "~/Library/Preferences/dev.tokama.app.plist",
    "~/Library/Saved Application State/dev.tokama.app.savedState",
  ]
end
