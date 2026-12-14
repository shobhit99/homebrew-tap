cask "coauthor" do
  version "0.1.2"
  sha256 "9649d32dac130d979e0e1c5acc0cf333cdecf418633c51966f972edd0d55b2a9"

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
