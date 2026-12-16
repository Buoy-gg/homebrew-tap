cask "buoy" do
  arch arm: "AppleSilicon-arm64", intel: "Intel-x64"

  version "2.0.104"
  sha256 arm:   "a18555c43e6adce531d5783a8c744b99b0af926a4e81b761099122ec20bbe7df",
         intel: "bf46ac7bea4364e4a9bbaf825733a0a67393119ee8dc934be12529a034622983"

  url "https://github.com/Buoy-gg/Buoy-Desktop/releases/download/v#{version}/Buoy-macOS-#{arch}-#{version}.dmg",
      verified: "github.com/Buoy-gg/Buoy-Desktop/"
  name "Buoy Desktop"
  desc "Devtools for your app, on your computer"
  homepage "https://buoy.gg/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Buoy.app"

  zap trash: [
    "~/Library/Application Support/Buoy",
    "~/Library/Caches/Buoy",
    "~/Library/Caches/buoy-updater",
    "~/Library/Caches/gg.buoy.desktop",
    "~/Library/Caches/gg.buoy.desktop.ShipIt",
    "~/Library/Logs/Buoy",
    "~/Library/Preferences/gg.buoy.desktop.plist",
    "~/Library/Saved Application State/gg.buoy.desktop.savedState",
  ]
end
