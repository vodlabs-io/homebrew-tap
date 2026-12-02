cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.32"
  sha256 arm:   "c59672499abf7757fefba7dfd4a0d5b8f4193f1f3584f6ac49f45f9623ce5e9c",
         intel: "4b95b2394f969ad60e87c2b259af574d2d239a78385ef91b8828661ec815353f"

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
