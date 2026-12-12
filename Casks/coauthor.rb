cask "coauthor" do
  version "0.1.1"
  sha256 "f52a87e567726e9634764281d907a4d44edabbe259da20f35350e22a4b44be59"

  url "https://github.com/shobhit99/coauthor-releases/releases/download/v#{version}/Coauthor-#{version}.dmg"
  name "Coauthor"
  desc "On-device writing assistant for text completion and rewriting"
  homepage "https://coauthor.so/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Coauthor.app"

  zap trash: [
    "~/Library/Caches/com.coauthor.Coauthor",
    "~/Library/HTTPStorages/com.coauthor.Coauthor",
    "~/Library/Preferences/coauthor.compose.plist",
    "~/Library/Preferences/com.coauthor.Coauthor.plist",
    "~/Library/Saved Application State/com.coauthor.Coauthor.savedState",
  ]
end
