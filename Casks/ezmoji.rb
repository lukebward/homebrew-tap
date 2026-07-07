cask "ezmoji" do
  version "1.0.1"
  sha256 "f5546f83f87a19645acd2b8eaf234e74cc37a84ba748d92063d8fcaa8dbc6542"

  url "https://github.com/lukebward/Ezmoji/releases/download/v#{version}/Ezmoji-#{version}.zip"
  name "Ezmoji"
  desc "System-wide :emoji: autocomplete — type :name, hit Tab"
  homepage "https://github.com/lukebward/Ezmoji"

  app "Ezmoji.app"

  uninstall quit: "dev.lukeward.Ezmoji"

  zap trash: [
    "~/Library/Preferences/dev.lukeward.Ezmoji.plist",
  ]

  caveats <<~EOS
    Ezmoji is not notarized. If macOS blocks the first launch:
      xattr -d com.apple.quarantine /Applications/Ezmoji.app

    Then grant the permission it needs to watch for :shortcodes:
      System Settings → Privacy & Security → Accessibility → enable Ezmoji
  EOS
end
