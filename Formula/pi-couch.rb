class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261211"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261211/pi-couch-macos-universal.zip"
    sha256 "f86141a4a7291831e2aa7157a15cf986c6a13b528515599196dc0d4faf53806f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261211/pi-couch-linux-amd64.zip"
    sha256 "dc27cb80c55900294e8c7b61c44b2e5093e13ae4c8231c3039199c58a55b7b82"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261211/pi-couch-linux-arm64.zip"
    sha256 "03626acf2ac28e054571f1d85cdd30676a727c2f75010a2a957e22b9bd6ffc38"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
