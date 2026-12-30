class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.32.0/clio-darwin-arm64"
      sha256 "f3e70b34a2cbf69a321caa79565dd3babd58e5c9d9eb2ab764d12783af4fcb20"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.32.0/clio-darwin-amd64"
      sha256 "b2e37ce794b8f60f0afc80590d234b4c456ac33ad9da0383df4c7013ff0dc3c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.32.0/clio-linux-arm64"
      sha256 "ffdac4733914a896c87ba07b7d56487397fac399097747adfd728d114dcdf003"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.32.0/clio-linux-amd64"
      sha256 "71f84ad9795af0b09a2772966f104e23c3a6688525bc7891eb9a215a78ff0f28"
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
