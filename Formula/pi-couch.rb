class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261214.2"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.2/pi-couch-macos-universal.zip"
    sha256 "90c6f5ee0d31d8ebec6902e80d14b04f9ecd785ffbd11cf954bb4a2f404a7a32"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.2/pi-couch-linux-amd64.zip"
    sha256 "499b7a97560c2ebf2e25a994d3a1df11ce92a59e9e2aa899bea171e5193b3b0c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.2/pi-couch-linux-arm64.zip"
    sha256 "77f880340e9a3de3ff37a3550f0e00e2ea9183edd7b87824f9b04cafb88ce053"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
