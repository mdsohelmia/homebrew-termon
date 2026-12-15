cask "termon" do
  version "0.1.3"
  sha256 "167ba1865035ee181b6f809326bafd99d71df8519716c47f6a71d1cbfd4911bd"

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

  # Termon isn't notarized yet, so macOS would refuse the first open. The
  # download is already checked against the sha256 above; clearing the
  # quarantine flag spares users the Open Anyway step.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Termon.app"],
        writable_paths: ["Termon.app"],
        writable_base:  :appdir
  end

  # Upgrades and uninstalls quit a running Termon first.
  uninstall quit: "dev.termon.Termon"

  zap trash: [
    "~/Library/Application Support/dev.termon.Termon",
    "~/Library/Caches/dev.termon.Termon",
    "~/Library/Preferences/dev.termon.Termon.plist",
    "~/Library/Saved Application State/dev.termon.Termon.savedState",
  ]

  caveats <<~EOS
    Termon is not notarized by Apple yet. Homebrew cleared the quarantine
    flag after checking the download, so it opens without the Gatekeeper
    prompt.
  EOS
end
