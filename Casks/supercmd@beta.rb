cask "supercmd@beta" do
  version "2.0.4-beta.2"
  sha256 "c639442c2ab3bf69d513974addb05507622bc13df36e5e2a01c4c53c9f634e1f"

  url "https://github.com/SuperCmdLabs/SuperCmd-v2-releases/releases/download/#{version}/SuperCmd.dmg"
  name "SuperCmd Beta"
  desc "Raycast-style command launcher"
  homepage "https://supercmd.sh/"

  conflicts_with cask: "supercmd"
  depends_on macos: :sequoia

  app "SuperCmd.app"

  zap trash: [
    "~/Library/Application Support/com.supercmd.SuperCmd",
    "~/Library/Application Support/SuperCmd",
    "~/Library/Caches/com.supercmd.SuperCmd",
    "~/Library/Preferences/com.supercmd.SuperCmd.plist",
  ]
end
