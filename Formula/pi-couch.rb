class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261202"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261202/pi-couch-darwin-arm64"
    sha256 "72eaa1c58d21ee3749630a42d6f4e5dfdcfa0278d1ec5fbfeaf5f953ba845f6b"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261202/pi-couch-darwin-amd64"
    sha256 "5dc3783b86d5c5c65524d67508b26eb06aa2bbdf2bc20643d2e413ad2beb44ff"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261202/pi-couch-linux-amd64"
    sha256 "e23d024d573c39ddbf96b05f37d9c551f2f07ebabc8eb5a47812c9d2e205dd0b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261202/pi-couch-linux-arm64"
    sha256 "44baf374be1c581f8c5fa6a7ef9173650a08b67aa1e7eefb56c7402037003f91"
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
