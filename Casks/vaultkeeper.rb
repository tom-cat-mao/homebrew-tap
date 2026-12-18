cask "vaultkeeper" do
  version "0.9.2"
  sha256 "c8c82b1b319db2fefba48ac0f7b1c907ad90893b46052582191066d8b1f6de26"

  url "https://github.com/avbel/vaultkeeper/releases/download/v#{version}/Vaultkeeper-v#{version}-arm64.app.zip"
  name "Vaultkeeper"
  desc "Bitwarden-compatible password manager for the desktop"
  homepage "https://github.com/avbel/vaultkeeper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Vaultkeeper.app"

  uninstall launchctl: "vaultkeeper",
            quit:      "org.vaultkeeper.desktop"

  zap trash: [
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/org.vaultkeeper.browser.json",
    "~/Library/Application Support/Microsoft Edge/NativeMessagingHosts/org.vaultkeeper.browser.json",
    "~/Library/Application Support/Mozilla/NativeMessagingHosts/org.vaultkeeper.browser.json",
    "~/Library/Application Support/vaultkeeper",
    "~/Library/LaunchAgents/vaultkeeper.plist",
    "~/Library/Logs/vaultkeeper",
  ]

  caveats <<~EOS
    Vaultkeeper is signed with its own certificate, not notarized by Apple, so macOS blocks the
    first start ("Apple could not verify…"). Open it once, then choose Open Anyway in
    System Settings → Privacy & Security, or run:
      xattr -dr com.apple.quarantine /Applications/Vaultkeeper.app
    Disable Settings → Security → Update automatically to keep upgrades under Homebrew control.
    Log out of each account in the app before `brew uninstall --zap`: refresh tokens stay in the
    login keychain under items prefixed "vaultkeeper".
  EOS
end
