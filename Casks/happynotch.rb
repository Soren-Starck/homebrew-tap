cask "happynotch" do
  version "1.0.11"
  sha256 "224f71c42a0833a279715509839a86f6c8e54c8a38814e4ec3f2850a16b0502d"

  url "https://api.versionward.com/cdn/starck/happynotch/releases/#{version}/HappyNotch-#{version}.dmg"
  name "HappyNotch"
  desc "Reminders, meetings and music in the notch"
  homepage "https://starck.studio/happynotch"

  # Reads the same Sparkle appcast the app itself checks, so `brew livecheck`
  # always sees the newest published version.
  livecheck do
    url "https://api.versionward.com/v1/appcasts/starck/happynotch/stable.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself through Sparkle. Plain `brew upgrade` works too, as
  # with the SessionWatcher cask in this tap, so there is no `auto_updates true`.
  depends_on macos: :monterey

  app "HappyNotch.app"

  zap trash: [
    "~/Library/Application Support/HappyNotch",
    "~/Library/Caches/studio.starck.happynotch",
    "~/Library/HTTPStorages/studio.starck.happynotch",
    "~/Library/Preferences/studio.starck.happynotch.plist",
    "~/Library/Saved Application State/studio.starck.happynotch.savedState",
    "~/Library/WebKit/studio.starck.happynotch",
  ]
end
