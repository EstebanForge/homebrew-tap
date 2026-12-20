class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261220"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261220/pi-couch-macos-universal.zip"
    sha256 "76b927f0c4cb01fb254ccb8b73caae8c696689caf830d5d8afe958f8dbbcd416"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261220/pi-couch-linux-amd64.zip"
    sha256 "bbb69baf8f2954ae28c25f027d030f4b3ae6db1da158d1a222b1c68d806553d8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261220/pi-couch-linux-arm64.zip"
    sha256 "b5ffea2ec854e7cc314f8398e98f71ae5e9b9ee08b826031ec4b51972c76af97"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
