class PiCouch < Formula
  desc "Phone client for the pi coding agents running on your server"
  homepage "https://github.com/EstebanForge/pi-couch"
  version "20261214.4"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.4/pi-couch-macos-universal.zip"
    sha256 "fbdf721a5a314b561fc4422e966c8882e42f80186d6308a2e01769dd2614baed"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.4/pi-couch-linux-amd64.zip"
    sha256 "bc6b29c5c1014d921379cb129af5e9eb8d8196524c445b04327b9b6e2986490d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/pi-couch/releases/download/20261214.4/pi-couch-linux-arm64.zip"
    sha256 "59c7521d6eb771353f25f30dae34650197647796a23af0f2d8f1a6649556154b"
  end

  def install
    bin.install "pi-couch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-couch --version")
  end
end
