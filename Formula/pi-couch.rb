class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261215.2"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215.2/pi-couch-macos-universal.zip"
    sha256 "485d419e868c7601e0fa3bc2aff6665d14237c67de5728d856c8aea992060f44"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215.2/pi-couch-linux-amd64.zip"
    sha256 "1586090f977f49f2546572f262f70954a377e38cb1cbfb9179a5c331685e0577"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261215.2/pi-couch-linux-arm64.zip"
    sha256 "73c2865e009687f50ea670f3dfb2b7bbdb73b1b4d71eae8328317e16531083e6"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
