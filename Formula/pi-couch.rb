class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261209"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261209/pi-couch-macos-universal.zip"
    sha256 "a99cc2597c7da0639a5ea70bf20759ba9780d16cad3a98ce6719f3550ae29f6a"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261209/pi-couch-linux-amd64.zip"
    sha256 "785de82684c8b8d44445d4cdc3b7c6613279f0906884c04b6ff53eb8987dcc84"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261209/pi-couch-linux-arm64.zip"
    sha256 "103093975b54d932b38cd47aae9c6b009803f30436ae721b0ec106da3b9ad9cf"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
