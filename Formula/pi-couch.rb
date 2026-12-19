class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261219"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261219/pi-couch-macos-universal.zip"
    sha256 "c6de407b277d72c3f765ac620486c811784156cce054775d5f57bb0f2aaf76a7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261219/pi-couch-linux-amd64.zip"
    sha256 "1cf3a2c50c4cd8fa38ce07cff17c3d8af1f6e06da66bbcb01861c67ce8362dae"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261219/pi-couch-linux-arm64.zip"
    sha256 "65c70679e7ddaf36dee2596f106751d217ecf344a2e6d83053178199312a48dd"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
