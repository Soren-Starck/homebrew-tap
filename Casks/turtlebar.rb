cask "turtlebar" do
  version "2.1.1"
  sha256 "621df1aaedd71eb3cde6e58cc0f0f1d59830b444d694548a8ebdaf11cae2d915"

  url "https://api.versionward.com/cdn/starck/turtlebar/releases/#{version}/TurtleBar-#{version}.dmg"
  name "TurtleBar"
  desc "Toggles Low Power Mode from the menu bar and automates it with rules"
  homepage "https://turtlebar.app/"

  # Reads the same Sparkle appcast the app itself checks, so `brew livecheck`
  # always sees the newest published version.
  livecheck do
    url "https://api.versionward.com/v1/appcasts/starck/turtlebar/stable.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself through Sparkle. Plain `brew upgrade` works too, as
  # with the SessionWatcher cask in this tap, so there is no `auto_updates true`.
  depends_on macos: :ventura

  app "TurtleBar.app"

  zap trash: [
    "~/Library/Application Support/TurtleBar",
    "~/Library/Caches/com.powertiny.app",
    "~/Library/HTTPStorages/com.powertiny.app",
    "~/Library/Preferences/com.powertiny.app.plist",
    "~/Library/Saved Application State/com.powertiny.app.savedState",
    "~/Library/WebKit/com.powertiny.app",
  ]
end
