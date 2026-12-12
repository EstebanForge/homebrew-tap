class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261212"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261212/pi-couch-macos-universal.zip"
    sha256 "fcf06556615793f5148b14395390790252f03f2951baeabf96d843cd5eee41ec"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261212/pi-couch-linux-amd64.zip"
    sha256 "e5e749d79430b70e967a18cf7a5ee048011fd3639a8b70608257b13568144e5e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261212/pi-couch-linux-arm64.zip"
    sha256 "21508e176e634015b51a026307f5bc1dd5f5e6857544c81f8c31ae35b8a769df"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
