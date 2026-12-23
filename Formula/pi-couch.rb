class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261223"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261223/pi-couch-macos-universal.zip"
    sha256 "d2206c8bd422e7be02cd430bd729612a14390ae1e70cf5bc87967ce1e306f759"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261223/pi-couch-linux-amd64.zip"
    sha256 "e35fd978ac45cd54f5049604bb324bf4a61cddb5eb6af9b51b00eeb91404556f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261223/pi-couch-linux-arm64.zip"
    sha256 "2e1e1677eac317aa134e889087a67519939b0f98c30c062af8b78651efa69761"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
