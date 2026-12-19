class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261218.3"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.3/pi-couch-macos-universal.zip"
    sha256 "51fc91aba1f43c58cd9e8753aec6c27d1df36f24446e25db8b14f8fd02562113"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.3/pi-couch-linux-amd64.zip"
    sha256 "a7075df4349a7c8394b07b5b4e47e98dc1a9fe552e81b1d1c3f42025ca0d8263"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.3/pi-couch-linux-arm64.zip"
    sha256 "5b7d86510318dc3be7046ac36cd672b0ee33e261988a3fd61171a198a5196a9c"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
