cask "duly" do
  version "1.0.6"
  sha256 "900ae8a7355b2d47d1c29179b8d68315449f310859aa30e62bd80deb3efee8bf"

  url "https://api.versionward.com/cdn/starck/duly/releases/#{version}/Duly-#{version}.dmg"
  name "Duly"
  desc "Lets AI apps read and add to your Apple Calendar and Reminders"
  homepage "https://starck.studio/duly"

  # Reads the same Sparkle appcast the app itself checks, so `brew livecheck`
  # always sees the newest published version.
  livecheck do
    url "https://api.versionward.com/v1/appcasts/starck/duly/stable.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself through Sparkle. Plain `brew upgrade` works too, as
  # with the SessionWatcher cask in this tap, so there is no `auto_updates true`.
  depends_on macos: :sonoma

  app "Duly.app"

  zap trash: [
    "~/Library/Application Support/Duly",
    "~/Library/Caches/studio.starck.duly",
    "~/Library/HTTPStorages/studio.starck.duly",
    "~/Library/Preferences/studio.starck.duly.plist",
    "~/Library/Saved Application State/studio.starck.duly.savedState",
    "~/Library/WebKit/studio.starck.duly",
  ]
end
