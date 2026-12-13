class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261213.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261213.1/pi-couch-macos-universal.zip"
    sha256 "56020c64b96b9e175781ac795fb797f568d2e1f26c193bcbbb6d1ffa8f580800"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261213.1/pi-couch-linux-amd64.zip"
    sha256 "046e68356fd63dec27c6b56c3663de0a91474602b4ebede007b41b4c1b9c83a4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261213.1/pi-couch-linux-arm64.zip"
    sha256 "87e780381ee96f2b8e87af4c31ad6a6a98a02325a7cd452540fda644565fc9bf"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
