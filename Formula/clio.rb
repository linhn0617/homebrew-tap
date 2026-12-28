class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.0/clio-darwin-arm64"
      sha256 "0c9387514f9d92b0ad0b183b541729eea3d76a691884e1d7ce33e12bf226b256"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.0/clio-darwin-amd64"
      sha256 "5d7a3db2df2f3eddb65fa595c67a3d003a36cf6731f208e895f643e12e8a699d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.0/clio-linux-arm64"
      sha256 "484a602d08ad18f6d732d7d03918efa8e59f8dea1e5d1994ae0ff71d5ca8a32d"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.27.0/clio-linux-amd64"
      sha256 "d0b65e96a0e0a98e7f1311e33235e644e8a5a6a70754bb8c13f63674d1a7b479"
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
