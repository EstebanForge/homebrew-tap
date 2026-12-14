class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261214.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.1/pi-couch-macos-universal.zip"
    sha256 "4d59bfd6f256cb9c9fe5cda755af54127804667b26450f0045199e2b25dcf0b6"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.1/pi-couch-linux-amd64.zip"
    sha256 "c265a66d4d7c0a3f7f52e0d7c80cdfc7470360a5f3ba62fd676ccc20b02dc354"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.1/pi-couch-linux-arm64.zip"
    sha256 "2cfb86e2f4cdb47c246ee5984526fedc688809a4cfc5cf5591f1880898a70206"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
