class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261207"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207/pi-couch-darwin-arm64"
    sha256 "55ce3a7af206f16030648bd9b700a6f9220df355e373f73db2fd89efe8332213"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207/pi-couch-darwin-amd64"
    sha256 "f914f5e4f3b21d3e5b0bb4a7a98150202b7f35b231318c5a9f4b48f97ceec865"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207/pi-couch-linux-amd64"
    sha256 "0a41f0ca333db66c676deaece867cb8b48f70db1fabd003862ca91085eebfc86"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207/pi-couch-linux-arm64"
    sha256 "efc2f99ee961553e7f6a6fa76816b23ecbaa6af66a747fa4ba511b560c6d449d"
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
