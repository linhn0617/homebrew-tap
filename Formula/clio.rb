class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.26.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.1/clio-darwin-arm64"
      sha256 "000bf145389953275f97fd960dba92fec224476c85c555ab10b0febcf5e22253"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.1/clio-darwin-amd64"
      sha256 "35e252e2d169680d8dfbee344ca3b93d9a2069fa43d3894aac59bab6d894d02d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.1/clio-linux-arm64"
      sha256 "de1d4bcdd798c456de137b8a91235b40025ef864f0c44cf6a56fcc6dd6ac1172"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.1/clio-linux-amd64"
      sha256 "14a9ea99741e3798f583f8290f2bd12e9bc65ba4f166ffcb0a0f399011bf26de"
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
