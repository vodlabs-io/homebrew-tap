cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.37"
  sha256 arm:   "1b4b283c98868877f210f1c47ee9ad104a838f7fb20884e1c03a4c4f90664895",
         intel: "f6b511ac732ab18274c22ebe5d4912cc9e0d3afd099996e7052e0ad0f2dc8fdf"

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
