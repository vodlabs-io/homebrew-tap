class Vod < Formula
  desc "Command-line live stream recorder for 50+ platforms (VodLabs Recorder)"
  homepage "https://vodlabs.io/features/command-line/"
  version "0.0.42"
  license "PolyForm-Noncommercial-1.0.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_darwin_arm64.tar.gz"
      sha256 "996ef742a97026d5b2997da6446016b6f436af75c60a422adb7796b1f93f01ac"
    end
    on_intel do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_darwin_amd64.tar.gz"
      sha256 "791c37211990f88a89178ca0a26974abc7ec1ad107ce0a491395f0df0e2d010a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_linux_arm64.tar.gz"
      sha256 "3cf1692fef1bdac4600f601b52543255eb88a5d8461abe1ff45f09eaf7111551"
    end
    on_intel do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_linux_amd64.tar.gz"
      sha256 "e849e34576953381471b4f75dce22613512d498197a3531b46dcedd84e51f468"
    end
  end

  def install
    bin.install "vod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vod --version")
  end
end
