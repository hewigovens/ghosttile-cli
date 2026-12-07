cask "ghosttile" do
  version "2.0.11"
  sha256 "e20b3dbc928d4a7ea78264fb7e8dd7b5bc975af8b15b705b7ddf1849cd19aa85"

  url "https://github.com/hewigovens/ghosttile-cli/releases/download/v#{version}/GhostTile-#{version}.zip"
  name "GhostTile"
  desc "Hide apps from the Dock and app switcher"
  homepage "https://ghosttile.hewig.dev/"

  livecheck do
    url "https://raw.githubusercontent.com/hewigovens/ghosttile-cli/main/docs/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "GhostTile.app"

  zap trash: [
    "~/.config/ghosttile",
    "~/Library/Caches/dev.hewig.ghosttile",
    "~/Library/HTTPStorages/dev.hewig.ghosttile",
    "~/Library/Preferences/dev.hewig.ghosttile.plist",
    "~/Library/Saved Application State/dev.hewig.ghosttile.savedState",
  ]
end
