cask "iconwright" do
  version "1.0.12"
  sha256 "593b60052cf5399cd2db40332035a36e040fa4415cfc247ce7bbe25d6947a173"

  url "https://api.versionward.com/cdn/starck/iconwright/releases/#{version}/IconWright-#{version}.dmg"
  name "IconWright"
  desc "Makes Liquid Glass app icons from a sentence or your old icon"
  homepage "https://starck.studio/iconwright"

  # Reads the same Sparkle appcast the app itself checks, so `brew livecheck`
  # always sees the newest published version.
  livecheck do
    url "https://api.versionward.com/v1/appcasts/starck/iconwright/stable.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself through Sparkle. Plain `brew upgrade` works too, as
  # with the SessionWatcher cask in this tap, so there is no `auto_updates true`.
  depends_on macos: :sequoia

  app "IconWright.app"

  zap trash: [
    "~/Library/Application Support/IconWright",
    "~/Library/Caches/studio.starck.iconwright",
    "~/Library/HTTPStorages/studio.starck.iconwright",
    "~/Library/Preferences/studio.starck.iconwright.plist",
    "~/Library/Saved Application State/studio.starck.iconwright.savedState",
    "~/Library/WebKit/studio.starck.iconwright",
  ]
end
