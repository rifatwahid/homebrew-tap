cask "notchamic" do
  version "1.0.1"
  sha256 "6aac61172649d5d8ecf6187287495b2390995c453e99debf6ac4c4327175d639"

  url "https://github.com/rifatwahid/notchamic/releases/download/v#{version}/Notchamic-#{version}.dmg"
  name "Notchamic"
  desc "Dashboard for the notch or Dynamic Island"
  homepage "https://rifatwahid.github.io/notchamic/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Notchamic.app"

  uninstall quit: "com.notchamic.app"

  zap trash: [
    "~/Library/Caches/com.notchamic.app",
    "~/Library/HTTPStorages/com.notchamic.app",
    "~/Library/Preferences/com.notchamic.app.plist",
  ]

  caveats <<~EOS
    Notchamic is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security,
    scroll down and click "Open Anyway".

    It has no Dock or menu bar icon at first: rest the pointer on the notch,
    or on the middle of the top edge of the screen.
  EOS
end
