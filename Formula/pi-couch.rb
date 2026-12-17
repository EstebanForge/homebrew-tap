class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261217"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261217/pi-couch-macos-universal.zip"
    sha256 "e5703fd10afe80a6e0f56995328f907261dbb69ed7372d41358791123ac19275"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261217/pi-couch-linux-amd64.zip"
    sha256 "bc0b43f5ebd3d4f666539821eb1e395b2bab4f29cbc1506c9c8de0ebaabc2e45"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261217/pi-couch-linux-arm64.zip"
    sha256 "eadbf7c28af34fa59ec85e8b166cb21acdee2bf95ff24be95925053b6e087a7c"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
