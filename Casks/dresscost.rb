cask "dresscost" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.0.0"
  sha256 arm:   "27a16af1af72431709058e0be264227703221e0fee8f30c5dd2d7389c24590e2",
         intel: "29bc2964778bc5cea03121b46636e193084834eebaca30dbdf536823a66b101c"

  url "https://github.com/kasun007/DressCost/releases/download/v#{version}/DressCost-#{version}-#{arch}.dmg"
  name "DressCost"
  desc "Garment costing, pricing and sales tracking for small fashion businesses"
  homepage "https://github.com/kasun007/DressCost"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "DressCost.app"

  zap trash: [
    "~/Library/Application Support/com.dresscost.desktop",
    "~/Library/Caches/com.dresscost.desktop",
    "~/Library/Preferences/com.dresscost.desktop.plist",
    "~/Library/Saved Application State/com.dresscost.desktop.savedState",
    "~/Library/WebKit/com.dresscost.desktop",
  ]

  caveats <<~EOS
    DressCost isn't signed with an Apple Developer ID yet, so the first time you open it
    macOS will refuse. Open System Settings › Privacy & Security, click "Open Anyway"
    next to DressCost, then open it again. You only need to do this once per version.

    Your data and backups are kept when you upgrade or uninstall. `--zap` deletes the
    data (not the backups in Documents/DressCost Backups): back up first.
  EOS
end
