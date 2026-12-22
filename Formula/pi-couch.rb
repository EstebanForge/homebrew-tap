class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261221.2"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221.2/pi-couch-macos-universal.zip"
    sha256 "8cae98843f2e8d5c7a51e6e891c4c12985f7b93dc27054df5e0bb844fa1f6426"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221.2/pi-couch-linux-amd64.zip"
    sha256 "47daf2287b01892e61989c836929801e5aaf4d58ca8303820c5eb6036d820cf1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221.2/pi-couch-linux-arm64.zip"
    sha256 "341196ce796c6fb5f84500d294c726dfef0a35fe35406d92d8a738fcfd542952"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
