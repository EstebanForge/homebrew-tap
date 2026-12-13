class ConstructCli < Formula
  desc "Secure loading program (sandbox) for AI Agents"
  homepage "https://github.com/EstebanForge/construct-cli"
  version "3.1.2"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.2/construct-cli-macos-universal.zip"
    sha256 "6cfafb5b072b16711b74bf860b01271eebc3ef86134ccc1d258d544d7b2f4139"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.2/construct-cli-linux-amd64.zip"
    sha256 "a690deeb3d8a91c7ebe5876f63b49770e2f2765eabacae222e8a4d676a362e5f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/construct-cli/releases/download/3.1.2/construct-cli-linux-arm64.zip"
    sha256 "cd52ac1a898d52e33a245b555422a16969d24a56d3453edee5919704a2489156"
  end

  def install
    bin.install "construct"
  end

  test do
    assert_match "version", shell_output("#{bin}/construct --version")
  end
end