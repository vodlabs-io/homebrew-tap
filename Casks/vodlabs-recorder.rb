cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.38"
  sha256 arm:   "ab5daae43adceb018dc53e02e0dcbeaa1f5f89a8e384b43ee7709b41b152f778",
         intel: "35af3cf3987d4496740e59fec3d608f2c8ded2ea536a61725da43d1a72e8ecb9"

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
