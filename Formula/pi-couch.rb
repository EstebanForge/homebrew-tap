class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261221"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221/pi-couch-macos-universal.zip"
    sha256 "51e585ae910f6c0d3285f4c43c06844776a7a64fdccb2930b96c8f4ea00a3e4b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221/pi-couch-linux-amd64.zip"
    sha256 "8c1e0f45a24d8e0bbae80ab886c510026ee2ea5b6481d94d3e72c0983465b21d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261221/pi-couch-linux-arm64.zip"
    sha256 "691b3347f5fdf1d3b706cdcecf0b6fd88b8b60037f81c831603ba614846a87b3"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
