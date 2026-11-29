cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.31"
  sha256 arm:   "3f2ace904113f632a3389d05e8d56e087e998dfe1f096a303744e7961d9f9984",
         intel: "90cf9a6c515f75bbd5f874178f8a5d1ad7579ac1430752e4d6b51ef86d632791"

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
