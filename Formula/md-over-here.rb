class MdOverHere < Formula
  desc "Fetch web pages and convert to clean markdown for LLMs"
  homepage "https://github.com/EstebanForge/md-over-here"
  version "1.0.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/md-over-here/releases/download/1.0.1/md-over-here-macos-universal.zip"
    sha256 "abfb1ac1829181b0ea2e1ae3b0c7c8088e705871d46022a5eab182dbc8cb99c2"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/md-over-here/releases/download/1.0.1/md-over-here-linux-amd64.zip"
    sha256 "9e3266c95a644cb672168ab9c5049947e6553ad797072432830532fb18bd467d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/md-over-here/releases/download/1.0.1/md-over-here-linux-arm64.zip"
    sha256 "48c86a5a9cec500347c281425ff715a48c0ec6eb40bbfed94419ce6bcf1aeec8"
  end

  def install
    bin.install "md-over-here"
  end

  test do
    assert_match "fetches web pages", shell_output("#{bin}/md-over-here --help")
  end
end
