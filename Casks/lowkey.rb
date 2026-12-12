cask "lowkey" do
  version "1.0"
  sha256 "d0acf847504847f7a9af727d7b0bd1046309044249a15054a9c7ecf554712a9d"

  url "https://github.com/fellowgeek/lowkey/releases/download/v#{version}/lowkey.dmg"
  name "LowKey"
  desc "On-device English dictation"
  homepage "https://github.com/fellowgeek/lowkey"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "LowKey.app"

  uninstall quit: "com.uberpub.LowKey"

  zap trash: [
    "~/Library/Application Support/LowKey",
    "~/Library/Caches/com.uberpub.LowKey",
    "~/Library/HTTPStorages/com.uberpub.LowKey",
    "~/Library/Preferences/com.uberpub.LowKey.MenuWindowCheck.*.plist",
    "~/Library/Preferences/com.uberpub.LowKey.plist",
  ]
end
