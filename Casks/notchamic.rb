cask "notchamic" do
  version "1.0.5"
  sha256 "946bbbb98f526c14727d35e09131ec4097d8e9e72d68237cc2b9d33c7b06b79a"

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

  # Notchamic is not notarized by Apple, and macOS would block its first start. Homebrew has already
  # compared the download with the checksum above, so this removes the mark that says it came from the
  # internet. The caveats tell the user.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Notchamic.app"], must_succeed: false
  end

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
    Notchamic is not notarized by Apple, so macOS would block its first start.
    This installation removed that block, for Notchamic only.
    If it is blocked anyway: System Settings > Privacy & Security > Open Anyway.

    It has no Dock or menu bar icon at first: rest the pointer on the notch,
    or on the middle of the top edge of the screen.
  EOS
end
