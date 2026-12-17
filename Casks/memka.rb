cask "memka" do
  version "0.5.0"
  sha256 "a362d4c4c10d49a69f02f3fcd4215c92b1120a7cb92366edee2b438c8f5c73e9"

  url "https://github.com/ivshestakov/memka.app/releases/download/v#{version}/Memka-#{version}.dmg"
  name "Memka"
  desc "Menu-bar notes on who needs to hear what, sorted by person"
  homepage "https://panic-kit.com/memka/"

  livecheck do
    url "https://panic-kit.com/memka/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Memka.app"

  uninstall quit: "com.ivshestakov.memoryapp"

  zap trash: [
    "~/Library/Application Support/Memka",
    "~/Library/Logs/Memka.log",
    "~/Library/Logs/Memka.old.log",
    "~/Library/Preferences/com.ivshestakov.memoryapp.plist",
  ]

  caveats <<~EOS
    To notice the double right Command key, Memka needs Input Monitoring:
      System Settings → Privacy & Security → Input Monitoring → enable Memka
    Without it, use Control-Option-M.

    If you added a Claude API key, it stays in the macOS Keychain after
    `brew uninstall --zap`. To remove it:
      security delete-generic-password -s com.ivshestakov.memoryapp.anthropic
  EOS
end
