class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.28.0/clio-darwin-arm64"
      sha256 "881d4c219d7a5dcbb5ad9c38a7dc1101eb20fddfd73b2f030d06cecab36a9921"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.28.0/clio-darwin-amd64"
      sha256 "501df6d10f33e0bc5e66edcc906431f102164770912923493840cb24c4f38018"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.28.0/clio-linux-arm64"
      sha256 "a6fc590143884e7686322b08a80caea54c5b4409cb032226104480e5ac0f6df4"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.28.0/clio-linux-amd64"
      sha256 "073a476519a784c2cb1448713fbfcb26d8489c7a976128d5620681a4b373e797"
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
