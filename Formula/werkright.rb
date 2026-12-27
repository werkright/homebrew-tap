class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.20"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.20"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "0bf07e70766f36a1708d499e05928ab45fe43ac5fae86c1d7ae58cd63746972a"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "7cad4a1ea3486abc023603350e2392a789e1bb29f1adffa02a393d263e26b466"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "f366d36367ad150a6372cf7b9390f183009c7471e401ca3d90558263846f68c3"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "50427d8116694c33214eee7263be3015e0f39c2f48ff7e3fc9c4928ddc10e3b9"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
