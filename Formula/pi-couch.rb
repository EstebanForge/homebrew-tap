class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261218.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.1/pi-couch-macos-universal.zip"
    sha256 "f50336b2e8712c469e66d2df5d9eac147c77c712009fc037caa038c7861b6893"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.1/pi-couch-linux-amd64.zip"
    sha256 "08996e62cfa06d10bd7331d8e74482a371977a539d3f5db51c84e2d8952cb843"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.1/pi-couch-linux-arm64.zip"
    sha256 "667315101f96adc420bc6df34aa514c3aa7d683b2b50034fe1349add59b5f6cb"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
