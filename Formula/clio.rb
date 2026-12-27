class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.25.0/clio-darwin-arm64"
      sha256 "400684eb20428dbef26d4d2699ed5b8c4d3c230c74d3389c32a33821ea1ecd48"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.25.0/clio-darwin-amd64"
      sha256 "8a3e7e08dc9f3479b94c6f0082a81f402231959cb39c1749c0c11cbc2060552b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.25.0/clio-linux-arm64"
      sha256 "0a3072955c4b5bbcac6e508585efdd68e2f9d98f5f18c6b03f20d1cf277f8e48"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.25.0/clio-linux-amd64"
      sha256 "527e5b634c0932d0110fce38b013272570373e412f446e065c558ff6a170fc38"
    end
  end

  def install
    bin.install Dir["clio-*"].first => "clio"
  end

  def caveats
    <<~EOS
      To register the MCP server and the Claude Code hooks, run:
        clio setup
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/clio --version")
  end
end
