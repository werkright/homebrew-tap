class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.18"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.18"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "7a295dc17f3c257b9ba01131d3416cb6518bee2ed79c74153ee9eaa860df6516"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "b19a9c7e5513ad0a5db34391dfe6ff83193119417c53db24331b26381e9afca1"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "4b9fd2c7e697e073d2c4a4f55f146df2df0b634f379687125fd58ae7b8c6cf29"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "b9774845f270d9f80444599c7ce4f5cc83a2a8301e8a5d01faae62ed372d2fd8"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
