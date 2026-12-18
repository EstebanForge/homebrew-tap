class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261218.2"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.2/pi-couch-macos-universal.zip"
    sha256 "c72806efebdcbbccd9f7bbd6f4065edd55f8568f11611bd009bdf39efa0144d4"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.2/pi-couch-linux-amd64.zip"
    sha256 "92aaa9f65178d5a404e5248dfb2e40baa44b2d6c35c4b16b6104e7d51792ea4f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261218.2/pi-couch-linux-arm64.zip"
    sha256 "7f676bb89a1e7a1096c14639b2007420b1e4da97ea991b5f389046a9b12aa653"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
