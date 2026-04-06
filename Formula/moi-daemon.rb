class MoiDaemon < Formula
  desc "Moi Secure AI Hub - Always-on daemon for iMessage transport and proactive AI"
  homepage "https://lorislab.fr/moi/server"
  url "https://github.com/lorislab/moi/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "PLACEHOLDER"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--product", "MoiDaemon"
    bin.install ".build/release/MoiDaemon" => "moi-daemon"

    # Install launchd plist
    prefix.install "Distribution/com.lorislab.moi-daemon.plist"
  end

  def caveats
    <<~EOS
      To start MoiDaemon as a background service:
        launchctl load ~/Library/LaunchAgents/com.lorislab.moi-daemon.plist

      To stop:
        launchctl unload ~/Library/LaunchAgents/com.lorislab.moi-daemon.plist

      Configuration:
        moi-daemon --help

      Setup guide: https://lorislab.fr/moi/server
    EOS
  end

  service do
    run [opt_bin/"moi-daemon"]
    keep_alive true
    log_path var/"log/moi-daemon.log"
    error_log_path var/"log/moi-daemon.err"
  end

  test do
    assert_match "MoiDaemon", shell_output("#{bin}/moi-daemon --help")
  end
end
