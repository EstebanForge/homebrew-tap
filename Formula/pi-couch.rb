class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261218"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218/pi-couch-macos-universal.zip"
    sha256 "278cf74fbb14a0b21cb6ba07792741a31853f127a20e64c25ed79919190d9356"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218/pi-couch-linux-amd64.zip"
    sha256 "54b8d794c938355bade4c43bba0658d6e14170af5d624ec2545ba7db7635f64c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218/pi-couch-linux-arm64.zip"
    sha256 "b7f96cb731ab150fadacdc44866c13645080cd87f497b6ca26dcb780c725345e"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
