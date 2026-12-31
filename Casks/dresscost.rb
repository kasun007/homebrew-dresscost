cask "dresscost" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.1.0"
  sha256 arm:   "13f90507ecec241c3692c0cc3ba9f327a3df072a48c7b408c1bfdad4cf949644",
         intel: "2fa42c038885f322155fdbeb12feb925eb9e9607963940ffd441bd0c7a63e7e9"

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
