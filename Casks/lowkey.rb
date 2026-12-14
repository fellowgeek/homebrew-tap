cask "lowkey" do
  version "1.1"
  sha256 "9c0e0cd61f20f4ea31bcf5b5effb787ac0f487f20de0ac899194402b04d0fc11"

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
