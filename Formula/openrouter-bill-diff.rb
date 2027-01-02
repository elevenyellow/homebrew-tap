class OpenrouterBillDiff < Formula
  desc "Local Claude Code and Codex bill auditor plus live OpenRouter vs Jarbird MCP server"
  homepage "https://github.com/elevenyellow/openrouter-vs-jarbird-live/tree/main/packages/openrouter-bill-diff"
  url "https://github.com/elevenyellow/openrouter-vs-jarbird-live/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "4e96fbc27696682b4bdd13b4cd953e4452f1a606201bcfb13ad87550d5ed0515"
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
