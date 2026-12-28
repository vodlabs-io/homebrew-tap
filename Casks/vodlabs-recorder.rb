cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.44"
  sha256 arm:   "761e6741bcf7025bbe637a4a49acc026419b6f0206c6d4865cc64310aaf147aa",
         intel: "7bfd4975cb449f2567897cdfd4082cf8f31c64511a655bf49349840e37d334bf"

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
