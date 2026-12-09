class Elgit < Formula
  desc "Git for humans, safely: sw, sync, publish, unpublish, undo, branches"
  homepage "https://github.com/EstebanForge/elgit"
  version "0.3.2"
  license "MIT"

  # sha256 placeholders: the update-formula workflow rewrites url and sha256
  # on the release dispatch. Do not install before that runs.
  if OS.mac?
    url "https://github.com/EstebanForge/elgit/releases/download/0.3.2/elgit-macos-universal.zip"
    sha256 "dc908cdd4b266cc7595bcc02d3559646a51828b5be4658629a2df2c9d1817b19"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/elgit/releases/download/0.3.2/elgit-linux-amd64.zip"
    sha256 "d855accf6d1b5f1b651e40b0ad98804edccfab35a1dd11f81bf2a09253eb2c3b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/elgit/releases/download/0.3.2/elgit-linux-arm64.zip"
    sha256 "5b5310133d6c7e401ddccde706722581b4f1ad51f776154f745dfc1700da5483"
  end

  depends_on "git" => [:recommended, "2.24"]

  def install
    bin.install "elgit"
  end

  test do
    assert_match "elgit version", shell_output("#{bin}/elgit --version")
  end
end
