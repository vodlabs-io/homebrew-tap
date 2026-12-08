cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.34"
  sha256 arm:   "b6433c5bd86b50770338b7ab6486bd7bb3565495665eef6e21de65f90e68c5c2",
         intel: "7165347caa45f63b48f6e9ae10ad14a496b43dca01bc39416acde11a391ef18c"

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
