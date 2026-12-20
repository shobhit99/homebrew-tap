cask "coauthor" do
  version "0.1.3"
  sha256 "c37bd2f8dbfc2dfcc9e09b75065f9a847c26423a3c13e4c63e4bfd502e2c98aa"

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
