class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261205.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205.1/pi-couch-darwin-arm64"
    sha256 "527929ec03176b9df79d31e0783844ae136dad0609a1b897b314fa0e9b45555d"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205.1/pi-couch-darwin-amd64"
    sha256 "76932f9ba9a810813973db0bf8236dffedf299c092c82210676f6a5013c33a3e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205.1/pi-couch-linux-amd64"
    sha256 "fbd12a934b34672acd4913e1f31713eb96860cb3b1d05cc0f11c11e412f168c3"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205.1/pi-couch-linux-arm64"
    sha256 "26172604d20f4c29969686500e33afcb51ccfa7685149aee8c6642e6c6243715"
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
