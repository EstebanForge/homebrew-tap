class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261221.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221.1/pi-couch-macos-universal.zip"
    sha256 "1d4a48b9bc969f1f3d2055a6c19cd53dfe32189024de04ba6896624d71092658"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221.1/pi-couch-linux-amd64.zip"
    sha256 "db6580967b702436f8737f589165a8767b3b1833c76c20b1ad434666cc86e27f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221.1/pi-couch-linux-arm64.zip"
    sha256 "b9db92d938994fdbecf3c29f787c2eb12fdba63d5b23a9b3e061560632f22406"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
