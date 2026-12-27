cask "notchamic" do
  version "1.0.4"
  sha256 "18b98de6af3382e173fba2c7223f7d855c829dadbfe2a8a697c3ce0bc77ae578"

  url "https://github.com/rifatwahid/notchamic/releases/download/v#{version}/Notchamic.dmg"
  name "Notchamic"
  desc "Dashboard for the notch or Dynamic Island"
  homepage "https://rifatwahid.github.io/notchamic/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Notchamic.app"

  uninstall quit: "com.notchamic.app"

  zap trash: [
    "~/Library/Caches/com.notchamic.app",
    "~/Library/Caches/com.notchamic.app.sparkle",
    "~/Library/Caches/com.notchamic.updater",
    "~/Library/HTTPStorages/com.notchamic.app",
    "~/Library/HTTPStorages/com.notchamic.updater",
    "~/Library/Preferences/com.notchamic.app.plist",
    "~/Library/Preferences/com.notchamic.updater.plist",
  ]

  caveats <<~EOS
    Notchamic is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security,
    scroll down and click "Open Anyway".

    It has no Dock or menu bar icon at first: rest the pointer on the notch,
    or on the middle of the top edge of the screen.
  EOS
end
