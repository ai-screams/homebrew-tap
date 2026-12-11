cask "azimuth" do
  version "2.1.1"
  sha256 "cb93d4db4c750dc67ec24222d6f05506f3a9b60da957185a800cc78baff62609"

  url "https://github.com/ai-screams/Azimuth/releases/download/v#{version}/Azimuth-#{version}.dmg",
      verified: "github.com/ai-screams/Azimuth/"
  name "Azimuth"
  desc "Keyboard-driven window manager for macOS"
  homepage "https://ai-scream.ai/Azimuth/"

  # Azimuth updates itself via Sparkle — let it, so brew doesn't fight the in-app updater.
  auto_updates true
  depends_on macos: :sonoma # safe floor; the app's real minimum (macOS 14 / Sonoma) is enforced at launch

  app "Azimuth.app"

  zap trash: [
    "~/Library/Preferences/com.aiscream.Azimuth.plist",
    "~/Library/Caches/com.aiscream.Azimuth",
    "~/Library/HTTPStorages/com.aiscream.Azimuth",
  ]
end
