class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261204"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204/pi-couch-darwin-arm64"
    sha256 "b968e50a420acedfb57e0cff8786b4ec7b820a7aeb5d2c8bb818c99ab84da98b"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204/pi-couch-darwin-amd64"
    sha256 "d47e92d6790ca065ce61d3566075a19f7645db8a1523d35acdc2e49f3f017dff"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204/pi-couch-linux-amd64"
    sha256 "6b5c10c6ba8f190ad72572dc400360f0e262bfcc9be2e348f0b595013583624f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204/pi-couch-linux-arm64"
    sha256 "98560937665c9d2c434f51778cf9a01406789a8d4448d7304573beeca7fbfb05"
  end

  # Bare single-binary release assets; the bot hashes the downloaded
  # file directly (no tar.gz stage).
  def install
    binary = Dir.children(Dir.pwd).find { |f| f.start_with?("pi-couch-") }
    bin.install binary => "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
