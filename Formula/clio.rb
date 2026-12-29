class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.29.0/clio-darwin-arm64"
      sha256 "89bd598173807681cb169cabda624b34751f82028a9a8da7897bbca26aab92e6"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.29.0/clio-darwin-amd64"
      sha256 "ca0b16e5e6ca07edbc8ccdda1fd3610a6c047d40a83d9b5ed43b6e08352be8f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.29.0/clio-linux-arm64"
      sha256 "6a92528fd669adc297609dcef8ea9c1f89a79cb38649f04376af04d86bd37886"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.29.0/clio-linux-amd64"
      sha256 "3a0113c0435e796b31c872b5c2f52bed56191ef980619454610400008bff4a0b"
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
