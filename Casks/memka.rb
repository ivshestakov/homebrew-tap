cask "memka" do
  version "0.4.0"
  sha256 "8edf0a711daf3d3c9b9a966839412dd898f20394c49c0befc2036053d13b7d1e"

  url "https://github.com/ivshestakov/memka.app/releases/download/v#{version}/Memka-#{version}.dmg",
      verified: "github.com/ivshestakov/memka.app/"
  name "Memka"
  desc "Menu-bar notes on who needs to hear what, sorted by person"
  homepage "https://panic-kit.com/memka/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
