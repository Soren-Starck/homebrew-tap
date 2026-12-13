cask "messageproof" do
  version "1.0.1"
  sha256 "f5f1ff31227027a187f6282cc717b3004792c85b12b61dc91d9dd7cef7cc90da"

  url "https://api.versionward.com/cdn/starck/messageproof/releases/#{version}/MessageProof-#{version}.dmg"
  name "MessageProof"
  desc "Exports a Messages conversation as a numbered PDF"
  homepage "https://starck.studio/messageproof"

  # Reads the same Sparkle appcast the app itself checks, so `brew livecheck`
  # always sees the newest published version.
  livecheck do
    url "https://api.versionward.com/v1/appcasts/starck/messageproof/stable.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself through Sparkle. Plain `brew upgrade` works too, as
  # with the SessionWatcher cask in this tap, so there is no `auto_updates true`.
  depends_on macos: :sonoma

  app "MessageProof.app"

  zap trash: [
    "~/Library/Application Support/MessageProof",
    "~/Library/Caches/studio.starck.messageproof",
    "~/Library/HTTPStorages/studio.starck.messageproof",
    "~/Library/Preferences/studio.starck.messageproof.plist",
    "~/Library/Saved Application State/studio.starck.messageproof.savedState",
    "~/Library/WebKit/studio.starck.messageproof",
  ]
end
