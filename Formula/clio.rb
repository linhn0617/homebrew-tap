class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.30.0/clio-darwin-arm64"
      sha256 "3ecc3f56ff810cb0dc44c7559556f860dc8841db0eb3fd144d6d0117d5cd5e30"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.30.0/clio-darwin-amd64"
      sha256 "c421805a2efeb3f58a808c055ac53d80f4ad56c72dbe1efe1a05f558b40941cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.30.0/clio-linux-arm64"
      sha256 "44c6da316286bc13bfeb8526813ac0f6c1c52480d2bce0c5d1c58c5dd5cf8d33"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.30.0/clio-linux-amd64"
      sha256 "ff07c9c77e13d710a21f7cc0821dbd8c45210f56740f19f778447395bfd30def"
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
