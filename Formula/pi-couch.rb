class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261214.3"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.3/pi-couch-macos-universal.zip"
    sha256 "6b86c538313462249a9a3e739873f0491f5dfce034dfee253cf8f3fd73a236b7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.3/pi-couch-linux-amd64.zip"
    sha256 "6fb1cedf30d51dff784ff71772900db95aa85c8540d8087b96c0794f7adc9edb"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.3/pi-couch-linux-arm64.zip"
    sha256 "fc5b9a0a3e31e94d5f41d4fcb7736a131b7278f864a49db77094f1ffd9d831bd"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
