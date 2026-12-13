class MdOverHere < Formula
  desc "Fetch web pages and convert to clean markdown for LLMs"
  homepage "https://github.com/EstebanForge/md-over-here"
  version "1.0.2"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/md-over-here/releases/download/1.0.2/md-over-here-macos-universal.zip"
    sha256 "d1d4041bd6b57526e4d1dd220f8cf898eb60b2d58e140d625210bb4ebd275277"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/md-over-here/releases/download/1.0.2/md-over-here-linux-amd64.zip"
    sha256 "071c52cacf3847f9dd0101e0d3c7bd58c30cc8b42b67edf325b0f5396d2be8a1"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/md-over-here/releases/download/1.0.2/md-over-here-linux-arm64.zip"
    sha256 "5ec0393de235462610498d58a3129a2369692b0a28069b0b5b8551000b5b6af7"
  end

  def install
    bin.install "md-over-here"
  end

  test do
    assert_match "fetches web pages", shell_output("#{bin}/md-over-here --help")
  end
end
