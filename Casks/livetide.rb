cask "livetide" do
  version "1.0.3"
  sha256 "15c58032eaf7b5fd5424aa41863ddfcf7c6e5b2661c14758d3bf2b4ebb3b85bd"

  url "https://api.versionward.com/cdn/starck/livetide/releases/#{version}/LiveTide-#{version}.dmg"
  name "LiveTide"
  desc "Calm moving scenes for your desktop"
  homepage "https://starck.studio/livetide"

  # Reads the same Sparkle appcast the app itself checks, so `brew livecheck`
  # always sees the newest published version.
  livecheck do
    url "https://api.versionward.com/v1/appcasts/starck/livetide/stable.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself through Sparkle. Plain `brew upgrade` works too, as
  # with the SessionWatcher cask in this tap, so there is no `auto_updates true`.
  depends_on macos: :monterey

  app "LiveTide.app"

  zap trash: [
    "~/Library/Application Support/LiveTide",
    "~/Library/Caches/studio.starck.livetide",
    "~/Library/HTTPStorages/studio.starck.livetide",
    "~/Library/Preferences/studio.starck.livetide.plist",
    "~/Library/Saved Application State/studio.starck.livetide.savedState",
    "~/Library/WebKit/studio.starck.livetide",
  ]
end
