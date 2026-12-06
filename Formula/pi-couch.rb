class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261206"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261206/pi-couch-darwin-arm64"
    sha256 "f804a1b3a138027ee9b3ab14c5edc5c9c0af33fadb0f8473ea28753f0c33f8cc"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261206/pi-couch-darwin-amd64"
    sha256 "47a3d9bb5bd4350fed76c62c16861a6037425c0de44277972c615034ef404e2d"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261206/pi-couch-linux-amd64"
    sha256 "ff5f1402cbd092852206ed1739d597af9eacb714d57623148fdd15286301f438"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261206/pi-couch-linux-arm64"
    sha256 "e43bfa896b5ed91535458b364c04c25a776d875be59e44fb72398fd78470e755"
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
