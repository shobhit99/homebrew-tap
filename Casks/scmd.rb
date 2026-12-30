cask "scmd" do
  version "0.1.1"
  sha256 "f793e9ba47320b3317cf062938866993e65aa2e9f06c5683e24f9c74d2389c72"

  url "https://github.com/shobhit99/scmd/releases/download/v#{version}/scmd.dmg"
  name "scmd"
  desc "Native actions for AI agents"
  homepage "https://github.com/shobhit99/scmd"

  # The app ships a Sparkle updater and updates itself from the same releases.
  auto_updates true
  depends_on macos: :sequoia

  app "scmd.app"
  binary "#{appdir}/scmd.app/Contents/MacOS/scmd"

  # ~/.config/scmd can hold links, snippets and notes from 0.1.0. They are the
  # user's own files.
  zap trash: [
    "~/Library/Caches/com.supercmd.scmd",
    "~/Library/Caches/scmd",
    "~/Library/HTTPStorages/com.supercmd.scmd",
    "~/Library/Preferences/com.supercmd.scmd.plist",
  ]
end
