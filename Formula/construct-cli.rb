class ConstructCli < Formula
  desc "Secure loading program (sandbox) for AI Agents"
  homepage "https://github.com/EstebanForge/construct-cli"
  version "3.1.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.1/construct-cli-macos-universal.zip"
    sha256 "923ac2f233c4ac1dcf9c0f7dee56a161b74dce31bfe15c930bbfd314f5d0ab17"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.1/construct-cli-linux-amd64.zip"
    sha256 "fb7ce2d37109e6c491e9067e5a28866f45f3bd1305d7a48dd1797b4dc06f0b49"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.1/construct-cli-linux-arm64.zip"
    sha256 "ca1c66e4a9b7767af081433af852877aff5ff8c41e956f33b7529417dc57fa64"
  end

  def install
    bin.install "construct"
  end

  test do
    assert_match "version", shell_output("#{bin}/construct --version")
  end
end