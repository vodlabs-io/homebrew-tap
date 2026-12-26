cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.43"
  sha256 arm:   "efc0b1915ff53d3b97b3ba6b44e79594b667fd1c98091f571bf6d65821326f97",
         intel: "a9d8fec706df1614c6e0b451bc47441e60dea8d97e6477283cc2d930078c1e4d"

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
