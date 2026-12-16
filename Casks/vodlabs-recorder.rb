cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.40"
  sha256 arm:   "8de2690a1381d762373936501151fa9dda3ed2036f1c9a76ac5e5ff57f4b5a01",
         intel: "172982372260b7f67c399cab1615bd2333b6f3211c185efff6df5a8ef785a35c"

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
