class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261212.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261212.1/pi-couch-macos-universal.zip"
    sha256 "1c8100163346d26aa08296707db8d29e2d0e3aae3ce5e26e87fdb46fc32e5b92"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261212.1/pi-couch-linux-amd64.zip"
    sha256 "dd584b370ae362fd9650be3463cf3d2032fde9c2c4b349dddd03969b572cf235"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261212.1/pi-couch-linux-arm64.zip"
    sha256 "c3df5e4d6cf62a4050c66cebb1381a0514053346a976d67de96b2d19ee3655dd"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
