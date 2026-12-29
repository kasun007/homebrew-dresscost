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

  # DressCost is signed ad hoc, not with an Apple Developer ID, so macOS
  # refuses to open a downloaded copy. Clear the "downloaded" flag brew sets.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DressCost.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.dresscost.desktop",
    "~/Library/Caches/com.dresscost.desktop",
    "~/Library/Preferences/com.dresscost.desktop.plist",
    "~/Library/Saved Application State/com.dresscost.desktop.savedState",
    "~/Library/WebKit/com.dresscost.desktop",
  ]

  caveats <<~EOS
    Installed the DressCost build for #{arch} Macs (DressCost-#{version}-#{arch}.dmg).

    Your data and backups are kept when you upgrade or uninstall. `--zap` deletes the
    data (not the backups in Documents/DressCost Backups): back up first.
  EOS
end
