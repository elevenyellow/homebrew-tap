class OpenrouterBillDiff < Formula
  desc "Local Claude Code and Codex bill auditor plus live OpenRouter vs Jarbird MCP server"
  homepage "https://github.com/elevenyellow/openrouter-vs-jarbird-live/tree/main/packages/openrouter-bill-diff"
  url "https://github.com/elevenyellow/openrouter-vs-jarbird-live/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "eac081879cd032c5f40e0663ad071694cc5351ef57ca5c874880e6675235f8cd"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["packages/openrouter-bill-diff/*"]
    chmod 0755, libexec/"bin/cli.mjs"
    chmod 0755, libexec/"bin/mcp.mjs"
    bin.install_symlink libexec/"bin/cli.mjs" => "openrouter-bill-diff"
    bin.install_symlink libexec/"bin/mcp.mjs" => "openrouter-bill-diff-mcp"
  end

  test do
    output = shell_output("#{bin}/openrouter-bill-diff --claude-code --demo --json")
    assert_match "\"is_demo\": true", output
    assert_match "anthropic/claude-opus-5.6", output
  end
end
