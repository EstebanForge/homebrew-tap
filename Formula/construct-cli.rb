class ConstructCli < Formula
  desc "Secure loading program (sandbox) for AI Agents"
  homepage "https://github.com/EstebanForge/construct-cli"
  version "3.1.3"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.3/construct-cli-macos-universal.zip"
    sha256 "1178bfce1561d3a18ec7c0aa0fbfe3526bf429cd0bc7c39cdf9c70398f6e19dd"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.3/construct-cli-linux-amd64.zip"
    sha256 "d61685f8ff6be215b9177d5f72ef788de93a8499f84886468a6bc99e8da6a576"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.3/construct-cli-linux-arm64.zip"
    sha256 "edeef83cfdaa8410a4b85e7abad65b5a66c7b9cf861458ac9e4b374e3f085e2a"
  end

  def install
    bin.install "construct"
  end

  test do
    assert_match "version", shell_output("#{bin}/construct --version")
  end
end