class Vod < Formula
  desc "Command-line live stream recorder for 50+ platforms (VodLabs Recorder)"
  homepage "https://vodlabs.io/features/command-line/"
  version "0.0.31"
  license "PolyForm-Noncommercial-1.0.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_darwin_arm64.tar.gz"
      sha256 "ce3832dec3ea42c570850a7c57f12d123e5c45de1acb6e7705c97ede2e8a6e52"
    end
    on_intel do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_darwin_amd64.tar.gz"
      sha256 "cf1ef32e1ad10a1858a4d6ca1c2b72d9bb5812a6410b1f11adf4a73b35f2e804"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_linux_arm64.tar.gz"
      sha256 "86125814619d88a8ce35d76d89e310aa385e8a6cba5588f38eac39f611b878be"
    end
    on_intel do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_linux_amd64.tar.gz"
      sha256 "fcd4da5192e41f4881aa651dc10675d198f4bf14ff2a6b4aa6ff99cd41478da5"
    end
  end

  def install
    bin.install "vod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vod --version")
  end
end
