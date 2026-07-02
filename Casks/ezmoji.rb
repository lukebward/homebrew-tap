cask "ezmoji" do
  version "1.0.0"
  sha256 "7c97a0a91cf5111b96b20c44f2670ad1d91b9143ae25ab5f9ab5bcd1a093fce0"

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
