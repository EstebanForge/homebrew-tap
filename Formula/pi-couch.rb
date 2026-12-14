class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261214"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214/pi-couch-macos-universal.zip"
    sha256 "1eb1332a29d617b3cf9d9d00f82a601ebac81b32d528c32643dfad65afe9d2d3"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214/pi-couch-linux-amd64.zip"
    sha256 "6ede110e01b9228ab35d42684224655957cc3ed6c780b867a3ece01d985658d1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214/pi-couch-linux-arm64.zip"
    sha256 "9096a4001bdb6e5bb67b7aff770a0b2da30c1abbe890b80cc77451ddbf1e58c0"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
