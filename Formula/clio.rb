class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.0/clio-darwin-arm64"
      sha256 "358d4825430a10977f29d9b56cfeb5a4f84ff4e38f2f102d404fb8a7d4b02d17"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.0/clio-darwin-amd64"
      sha256 "1098e3d1d5cf5c5638d15e2471e999351e42c34be1e8afb7bce71f683eb8033a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.0/clio-linux-arm64"
      sha256 "be41b7739d00075b2cb5a85195dbb0a7ac19d882c6296db945e8c07ce8a9bf36"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.26.0/clio-linux-amd64"
      sha256 "f5497a3fc723e46b18ed0be8f1e549f68af8b35e29b7b81f8af3b4ff5626037c"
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
