class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261207.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207.1/pi-couch-darwin-arm64"
    sha256 "ceed97fa123ed62b6e2aacaeb64f8f5808ceea445cb149a17436e1e84da29fc6"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207.1/pi-couch-darwin-amd64"
    sha256 "9e6568c01fa0e849a9dd735994299b23f7f18bc60f360cfea35f700a16f7643a"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207.1/pi-couch-linux-amd64"
    sha256 "ae5987f694ab2a4efc33b7801752127f2de642ad7c61f861f02b00a98f198d14"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261207.1/pi-couch-linux-arm64"
    sha256 "62b1bff65a4b0525659cd7ba6ea2044801f21e8c644a66f088506a8f501c9676"
  end

  # Bare single-binary release assets; the bot hashes the downloaded
  # file directly (no tar.gz stage).
  def install
    binary = Dir.children(Dir.pwd).find { |f| f.start_with?("pi-couch-") }
    bin.install binary => "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
