class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.27.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.1/clio-darwin-arm64"
      sha256 "ad109a4961bad96fff5518dd0e1b0f2fd7f7df7f442be3ecf1135c7ebb876741"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.1/clio-darwin-amd64"
      sha256 "53eb47da2ba8a1e15333af05fcfff0e1bd2af416e053c94c7b19019433755e5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.1/clio-linux-arm64"
      sha256 "cc824b8ef168cbed2f2d83a7f1408640c55db4c6760f66d99015a17297859ea1"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.1/clio-linux-amd64"
      sha256 "e9c88933b8001ef6e44a70a9ff202bad332620f74b6438eaf9626746fe0434cd"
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
