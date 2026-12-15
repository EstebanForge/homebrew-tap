class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261215"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215/pi-couch-macos-universal.zip"
    sha256 "b83dfea2b539cbac2f02d5aa586dc6083c0cb7c293de8e84d75785270b90f7e1"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215/pi-couch-linux-amd64.zip"
    sha256 "ba0fedc033fbfa69e2e7015aac1bf1a5ed23d97d0b16808ae72d28b88451b1b8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215/pi-couch-linux-arm64.zip"
    sha256 "98028223e1c3892ac6f8eff891fa690d04d6fef6e0bf96ad9d13fb1e2f81d1bc"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
