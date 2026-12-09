class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261208"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261208/pi-couch-darwin-arm64"
    sha256 "1faedb02f96a41bab7e124ca1e3d7a7f02c4069b2474a10fab4830f98fe51715"
  elsif OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261208/pi-couch-darwin-amd64"
    sha256 "892abec2a017e9c6a2fa44bfdd9803b40435253ac0f60b26f6ad493d911bcc76"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261208/pi-couch-linux-amd64"
    sha256 "e78bb036193be2f806467f35a7eb04f5f2c43145a6d6fe91af6d98ce7f5123bc"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261208/pi-couch-linux-arm64"
    sha256 "0d2c1db50b7812579c591500ed530002e364445ab0a6b84e5148eab8dd9b9163"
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
