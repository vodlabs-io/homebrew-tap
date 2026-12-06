cask "vodlabs-recorder" do
  arch arm: "arm64", intel: "x64"

  version "0.0.33"
  sha256 arm:   "13f872ce4c3f1eb823960181f6b47d8d1c4690f472611068927fc634048c283f",
         intel: "42975984f83c65c2eb97418ae16b9286e6bc578deb65c28a07dd5c65eeb9f6e3"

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
