class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.21"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.21"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "725aa12090f357684792a9f6d2d6b6e7a69beb1038ddb54fa7b571ac40fb696c"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "0fb7d8f3488294e38bff852287ce1f0c2505b1d3eca8e4a3b0d12369cb7ba14e"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "226f0ae596c2d3d03fd964febae2e2bf37cf839d443995986c43ddb4f5f48424"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "97df030fa040341f13129bf619e8ba756f856981bbfd59459ae8822a6905c79b"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
