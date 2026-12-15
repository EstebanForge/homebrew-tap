class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261214.5"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.5/pi-couch-macos-universal.zip"
    sha256 "df1bc249fc4ce44a4dbf7c8feb1d3550adfc89efd0b51a729b8cf08e2e21f034"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.5/pi-couch-linux-amd64.zip"
    sha256 "136c12e905e7d9a78068510a123659cf731da0e14c478ce6cc4633374fccaccd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.5/pi-couch-linux-arm64.zip"
    sha256 "01a25019ad633ac34bd193d712ddfbe4054e1f1b8d9d98d81cc2145e072521ae"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
