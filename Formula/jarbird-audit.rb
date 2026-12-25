class JarbirdAudit < Formula
  desc "Estimate OpenRouter vs Jarbird LLM token costs from public keyless rates"
  homepage "https://jarbird.com/compare/"
  url "https://github.com/elevenyellow/openrouter-vs-jarbird-live/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "c6cb89e3ebeea299c88da2369cafa7fc7475e7f1eab898799ea55b5edef67dce"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "audit.py"
    (bin/"jarbird-audit").write <<~SH
      #!/bin/bash
      exec "#{Formula["python@3.13"].opt_bin}/python3" "#{libexec}/audit.py" "$@"
    SH
  end

  test do
    assert_match "Estimate standard text token costs from public rates",
                 shell_output("#{bin}/jarbird-audit --help")
  end
end
