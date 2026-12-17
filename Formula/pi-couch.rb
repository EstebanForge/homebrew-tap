class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261217.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261217.1/pi-couch-macos-universal.zip"
    sha256 "ac203698c9f0c1746b3c2275e3dfdacb73db3e57dad18be7cd60205d53cf27c8"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261217.1/pi-couch-linux-amd64.zip"
    sha256 "3975d418be52d2f31bd68d3b17d51a0de8a6a50fb6b29b3fb62bb077260d45cf"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261217.1/pi-couch-linux-arm64.zip"
    sha256 "0895c7ac1071c6308fb99ea7f916db9cd56576786560b11566ffea349f44c830"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
