class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261215.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215.1/pi-couch-macos-universal.zip"
    sha256 "a603e08408e3c650cbd7d1f7e7cf41bd41200bb53cc42d5e534304e0450918e9"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215.1/pi-couch-linux-amd64.zip"
    sha256 "a54d5c645be5464d0ad9b745b7145474273786338a9cf9dc019857d808f19597"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215.1/pi-couch-linux-arm64.zip"
    sha256 "ef87e650c6a110e840216f33a754735be2242f8eae2459694be594800cdac224"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
