class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.24"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.24"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "a8ff056764cc4adeef2b55d5ec23fc8be61d58e7ad1a002a918cccfd65f6d0ac"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "1b86c946e4564ab86d387c5a89d09f45ee6f2df23792c18fb9b1ef72125ec562"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "c915f7f7bd21f377175209544e5f667f560f577d917c194c2a18063c16e0f9c3"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "08ab1a618b9599e1166f5ba332d8cc6589353d51052a4e6c53e2eb6bcb5f6084"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
