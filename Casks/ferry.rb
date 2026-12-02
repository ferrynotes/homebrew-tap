cask "ferry" do
  version "1.0.11"
  sha256 "57ec761cf1f474485d17a15dfdc43be9f8d91098f9ad23de6660e3798d1c3274"

  url "https://download.ferrynotes.com/mac/Ferry_#{version}_universal.dmg"
  name "Ferry"
  desc "Sticky notes on the desktop, in sync on every device you own"
  homepage "https://ferrynotes.com/"

  livecheck do
    url "https://download.ferrynotes.com/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Ferry.app"

  zap trash: [
    "~/Library/Application Support/sk8.nollie.ferry",
    "~/Library/Caches/sk8.nollie.ferry",
    "~/Library/Preferences/sk8.nollie.ferry.plist",
    "~/Library/WebKit/sk8.nollie.ferry",
  ]
end
