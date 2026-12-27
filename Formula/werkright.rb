class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.19"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.19"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "4823103308876f9c85db56588e4a6c2517c26df17ebe3e8ab06f3bdcc1a12f1b"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "a1b2adb40466945967ddb5d44de14bf9ed1bf32a7ea1dc76ff60b232f54cdee2"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "25fef3fa4bf5bb653fde1b2d1e32189cd50b45b595a84e897eedeedf589b1cbf"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "43669c734a5361cbb05afa42cb6fd2409b934168e68b2acb1f5019eb5c8f384e"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
