class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.22"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.22"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "ed1fce14341c615148601c6f7e0239f3553ea0c1d45e794ea18b03e171c82089"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "0e98464e7175b067cdee3d31aa71fc6e9a6c714f7d938685a15299767df7b8fd"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "6d393657f52a868d4778a6372c059d4494005501a6588e9a800234c928e4e35a"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "75f0e2647d1a369b1bb70ec761bfbab9bf110498a6cdc18dde551ab1a6eecb22"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
