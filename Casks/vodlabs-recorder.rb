cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.45"
  sha256 arm:   "72838ebc25da75b758ddd21bd9ff77b01cd29c1d2bf83d509016e26939c73073",
         intel: "7000d5998f46581bfa538e0db3f6d710863bb4c6aa7242d6f5f4e10c9905fc0f"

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
