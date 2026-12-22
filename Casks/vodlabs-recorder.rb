cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.42"
  sha256 arm:   "9b0adfa4962ca52e27b81314eaba952b8c9b904926ac62789a761acab5b4b4f6",
         intel: "9933b4fad119b964542056ad1f261a5e2c76f2d1c45ffd4b8947a9070ccba3ba"

  url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/VodLabs-Recorder-macOS-#{arch}.dmg"
  name "VodLabs Recorder"
  desc "Records live streams from 50+ platforms automatically"
  homepage "https://vodlabs.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "VodLabs Recorder.app"

  zap trash: [
    "~/Library/Application Support/vodlabs/recorder",
    "~/Library/Caches/vodlabs/recorder",
    "~/Library/Preferences/com.vodlabs.recorder.plist",
    "~/Library/Saved Application State/com.vodlabs.recorder.savedState",
  ]
end
