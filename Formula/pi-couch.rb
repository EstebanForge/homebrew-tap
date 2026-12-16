class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261216"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261216/pi-couch-macos-universal.zip"
    sha256 "5bd1ea791c5e4e2d0168e1344f1b5c159bfcb61acd1c8acc1b0201904fe257c3"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261216/pi-couch-linux-amd64.zip"
    sha256 "528eac14a0ed2204d796fbda38434e8ab93ccf8fdf2a6c4318a00fea3d3bb575"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261216/pi-couch-linux-arm64.zip"
    sha256 "aa910b9233d0c5463ab8ef7ce87f349a80bee085887eea344309e7fa4ce34ed3"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
