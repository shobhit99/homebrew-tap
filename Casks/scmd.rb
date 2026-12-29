cask "scmd" do
  version "0.1.0"
  sha256 "5b8fdb1c24a67bdc230290ead3e648d4d2ed84269a272a5278e64f03b37e83c5"

  url "https://github.com/shobhit99/scmd/releases/download/v#{version}/scmd.dmg"
  name "scmd"
  desc "Native actions for AI agents"
  homepage "https://github.com/shobhit99/scmd"

  # The app ships a Sparkle updater and updates itself from the same releases.
  auto_updates true
  depends_on macos: :sequoia

  app "scmd.app"
  binary "#{appdir}/scmd.app/Contents/MacOS/scmd"

  # Links, snippets and notes in ~/.config/scmd are the user's own files.
  zap trash: [
    "~/Library/Caches/com.supercmd.scmd",
    "~/Library/Caches/scmd",
    "~/Library/HTTPStorages/com.supercmd.scmd",
    "~/Library/Preferences/com.supercmd.scmd.plist",
  ]
end
