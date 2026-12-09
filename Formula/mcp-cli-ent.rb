class McpCliEnt < Formula
  desc "Context-guardian CLI for MCP servers"
  homepage "https://github.com/EstebanForge/mcp-cli-ent"
  version "1.5.1"
  license "MIT"

  if OS.mac?
    url "https://github.com/EstebanForge/mcp-cli-ent/releases/download/1.5.1/mcp-cli-ent-macos-universal.zip"
    sha256 "91a621bf070909be01bd8d7e07f586fcece274df2b9d464bcbc2043b51ca3749"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/EstebanForge/mcp-cli-ent/releases/download/1.5.1/mcp-cli-ent-linux-amd64.zip"
    sha256 "34134364668f66e13709478443a1983078cbc31e51c5f147ebd9cb11e5e15ce5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/EstebanForge/mcp-cli-ent/releases/download/1.5.1/mcp-cli-ent-linux-arm64.zip"
    sha256 "7eea04facadac6035c6c8aae6e76d1b8721ff3c99999af426f7ca6fc3929a00c"
  end

  def install
    bin.install "mcp-cli-ent"
  end

  test do
    assert_match "version", shell_output("#{bin}/mcp-cli-ent --version")
  end
end
