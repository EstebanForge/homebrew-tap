class Elgit < Formula
  desc "Git for humans, safely: sw, sync, publish, unpublish, undo, branches"
  homepage "https://github.com/EstebanForge/elgit"
  version "0.3.1"
  license "MIT"

  # sha256 placeholders: the update-formula workflow rewrites url and sha256
  # on the release dispatch. Do not install before that runs.
  if OS.mac?
    url "https://github.com/EstebanForge/elgit/releases/download/0.3.1/elgit-macos-universal.tar.gz"
    sha256 "2786a5fd180c3a1ab35f97852105906867a2a055dbabdea37d8fc9eaf0b4fe3f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/elgit/releases/download/0.3.1/elgit-linux-amd64.tar.gz"
    sha256 "951f74807ff3533950eb5218199c5fc1a59c8283cc0d0183a5e6757ae7ea5abd"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/elgit/releases/download/0.3.1/elgit-linux-arm64.tar.gz"
    sha256 "6af5952c0e0cc3e40d583b4469fb9e56a06fab05c572569a69f363c27c94772b"
  end

  depends_on "git" => [:recommended, "2.24"]

  def install
    bin.install "elgit"
  end

  test do
    assert_match "elgit version", shell_output("#{bin}/elgit --version")
  end
end
