class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261205"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205/pi-couch-darwin-arm64"
    sha256 "daa526cc01af5fa81fc029c169692a05bfc89aed1862d55671698b4151ca9c00"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205/pi-couch-darwin-amd64"
    sha256 "87f161a250ccf294e33a9de75b48b09b91d75da543569bdd0576d39f7ce3ff5f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205/pi-couch-linux-amd64"
    sha256 "9692719a7747ff3e4845946d52d5e70928a60897d10df519589241a38283d8dd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261205/pi-couch-linux-arm64"
    sha256 "9ac29e9ed33d2f7f5bafcd3723158598d46fb560fe094a05a517022b79646062"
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
