cask "termon" do
  version "0.1.0"
  sha256 "fea028f5e07fa8ea7f453ab35d27d20c1b5cccfd8e934dc9e25de1ecc2266b5b"

  url "https://github.com/mdsohelmia/termon/releases/download/v#{version}/Termon-#{version}-macos-universal.dmg"
  name "Termon"
  desc "Native SSH client and infrastructure workstation"
  homepage "https://github.com/mdsohelmia/termon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Termon.app"

  zap trash: [
    "~/Library/Application Support/dev.termon.Termon",
    "~/Library/Caches/dev.termon.Termon",
    "~/Library/Preferences/dev.termon.Termon.plist",
    "~/Library/Saved Application State/dev.termon.Termon.savedState",
  ]

  caveats <<~EOS
    Termon is not notarized by Apple yet, so macOS blocks the first open.
    Open it once, click Done, then System Settings → Privacy & Security →
    Open Anyway. Or, from a terminal:
      xattr -dr com.apple.quarantine "#{appdir}/Termon.app"
  EOS
end
