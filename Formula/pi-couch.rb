class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261222"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261222/pi-couch-macos-universal.zip"
    sha256 "5c1ebba7e98890248291cac5a387e44988e2d7947edda22ea92cb7d0bd77a35b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261222/pi-couch-linux-amd64.zip"
    sha256 "08d33bfc160a0ca04f193ca6c64df9d923e1c9e8a0260d957aff151f521efc64"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261222/pi-couch-linux-arm64.zip"
    sha256 "61a333f12df430e1254b1be558d6ee3aa620c8f8fbbea4a3d8a29928b4abd237"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
