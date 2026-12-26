cask "supercmd@beta" do
  version "2.0.4-beta.4"
  sha256 "7b948da736ef8b29c008481d4b49595d2cf85f56b3682de1b7f0e0e7ddeb636b"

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
