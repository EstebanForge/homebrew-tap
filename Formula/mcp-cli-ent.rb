class McpCliEnt < Formula
  desc "Context-guardian CLI for MCP servers"
  homepage "https://github.com/EstebanForge/mcp-cli-ent"
  version "1.6.0"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/mcp-cli-ent/releases/download/1.6.0/mcp-cli-ent-macos-universal.zip"
    sha256 "28d71b45751f78a36cb19773d2f4afcd6d3cee86141d8d5ed3fb2e787c11ac11"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/mcp-cli-ent/releases/download/1.6.0/mcp-cli-ent-linux-amd64.zip"
    sha256 "ec02e1742b50dbcccaa91582f2ab02598ce676c12fdc927d20e19bbafe73e4c5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/mcp-cli-ent/releases/download/1.6.0/mcp-cli-ent-linux-arm64.zip"
    sha256 "396a78cbaca4a9aca2bfbee89fdb069f5d77f055d9cad74badc2e299b37e8f1b"
  end

  def install
    bin.install "mcp-cli-ent"
  end

  test do
    assert_match "version", shell_output("#{bin}/mcp-cli-ent --version")
  end
end
