cask "aerospacebar" do
  version "1.1.2"
  sha256 "38cd9dcb519b8786cf3bb61fb09579558a4ee80a23d574b01cc6492839564eaf"

  url "https://github.com/tom-cat-mao/AeroSpaceBar/releases/download/v#{version}/AeroSpaceBar-v#{version}.zip"
  name "AeroSpaceBar"
  desc "Menu bar application for managing AeroSpace window manager spaces and windows"
  homepage "https://github.com/tom-cat-mao/AeroSpaceBar"
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "AeroSpaceBar.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AeroSpaceBar.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.rdrkr.AeroSpaceBar",
    "~/Library/Caches/com.rdrkr.AeroSpaceBar",
    "~/Library/Preferences/com.rdrkr.AeroSpaceBar.plist",
  ]
end
