class Clio < Formula
  desc "Local full-text search over Claude Code, Codex and Antigravity history"
  homepage "https://github.com/linhn0617/clio"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.31.0/clio-darwin-arm64"
      sha256 "fdd50d9157584530ded05ee2556549e3d371a08d43af260de523350d1887ad92"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.31.0/clio-darwin-amd64"
      sha256 "a8802b7511662e8f87dc6d1e937785d5cbf42d0be52dd1c0e1311dc8bc6d2ab3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/linhn0617/clio/releases/download/v0.31.0/clio-linux-arm64"
      sha256 "09c897988a1e06d813891750a2261d46066aa537766bd7f12f083556ebe7da3d"
    end
    on_intel do
      url "https://github.com/linhn0617/clio/releases/download/v0.31.0/clio-linux-amd64"
      sha256 "b990d9fef94b33cab4262b3f7d85e65184a4fc89aeadceb75b00b3c37ecdc6ea"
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
