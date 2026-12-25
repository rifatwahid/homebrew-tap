cask "notchamic" do
  version "1.0.0"
  sha256 "baf0ea31149d5a257870658052b0434b0d56084f9cee9ff73cb67b45e38a631d"

  url "https://github.com/rifatwahid/notchamic/releases/download/v#{version}/Notchamic-#{version}.dmg",
      verified: "github.com/rifatwahid/notchamic/"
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
  EOS
end
