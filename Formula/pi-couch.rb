class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261213"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261213/pi-couch-macos-universal.zip"
    sha256 "ff3c4f641fd6e13d27aa9940cdf6113f0b094eb98e2fc37e56fedf8ccdd39c87"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261213/pi-couch-linux-amd64.zip"
    sha256 "7f11975bac9b93ce39d9522c723d2101a9f055d11eaa7f8eb6330ef9c760a0d0"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261213/pi-couch-linux-arm64.zip"
    sha256 "8e5557bb9ee4a71705316a92704e4c3154faf82e2cf99c563fa6fda53a25b118"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
