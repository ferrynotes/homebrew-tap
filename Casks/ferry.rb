cask "ferry" do
  version "1.0.13"
  sha256 "eaefba3e29dd254367368b9c78197982d9f034bfeb5a9d3e503561fb250d01b7"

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
