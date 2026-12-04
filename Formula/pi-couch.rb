class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261204.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204.1/pi-couch-darwin-arm64"
    sha256 "25dc40d0876da53525b42c0ba1b628d361de3ae36ac9a5d883d6cf13e5d26e76"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204.1/pi-couch-darwin-amd64"
    sha256 "df9c271b6525ae081f0ce98746a165011fdeb963d55364990e3ec3f5969a855d"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204.1/pi-couch-linux-amd64"
    sha256 "14e9845253260aa640e8725622e6146d78e02624f363e1d45dfa1a5bff1c6c44"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261204.1/pi-couch-linux-arm64"
    sha256 "3df88ebb4c4d0414e29e1136031b668fe657ee8f7e61dabd7cc6fcb6896a8576"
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
