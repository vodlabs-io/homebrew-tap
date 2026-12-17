class Vod < Formula
  desc "Command-line live stream recorder for 50+ platforms (VodLabs Recorder)"
  homepage "https://vodlabs.io/features/command-line/"
  version "0.0.41"
  license "PolyForm-Noncommercial-1.0.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_darwin_arm64.tar.gz"
      sha256 "7c999151a7b9cbdc220b4cba344b79b1a68b7e089bf1fe08c70570b3bdef917d"
    end
    on_intel do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_darwin_amd64.tar.gz"
      sha256 "e1ce8470585b0ee02b4019680f8f2ff75265a2f07323d1a0e930182fd1e95807"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_linux_arm64.tar.gz"
      sha256 "59a549d484423e7e393be428ee66c1d255187cee274a0a76481afb16e29ad436"
    end
    on_intel do
      url "https://github.com/vodlabs-io/recorder/releases/download/v#{version}/cli_linux_amd64.tar.gz"
      sha256 "baf13919500fab7d9526450065b1291289ce831a9023fb70ed105e78bb756974"
    end
  end

  def install
    bin.install "vod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vod --version")
  end
end
