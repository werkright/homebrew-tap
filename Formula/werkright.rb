class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.23"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.23"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "e2085046731d090de4e9ba0f407e39f5f2cae694c9bdbe1847be7d285d6a26c5"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "650e8734cea9c25593f7a5ff9c78be22d5ffc74147b901296d191c6be953176c"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "f4c44200eec2fc504450f1243de0b2fd35c56fb5435bee4121c70f1050e20ae7"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "21839d313ad6bd6338d1f2e72508f10f0360b52f2750d9c00e1a4581083343bd"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
