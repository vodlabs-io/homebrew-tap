cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.41"
  sha256 arm:   "7fab9ac6ed38fe0d1bb60154e4bb87127eb970d248664f732c2d5e8c8db5fdc0",
         intel: "367c1c7458c4fabd4939ccb5e05b0b71249665c6230da5f842b50a5c1e22bcd8"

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
