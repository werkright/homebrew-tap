class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.25"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.25"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "0e72b644273b66e9fd6f58572545441ff61ba1eba3ec614b93ef10dbeb5a7f5f"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "3d42efd7fb2190ae10e9665088394cf8082d324180de18d5167fda52fbf3dfe9"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "15e2e4c630924817e41feccf1053ad15fd3fa02788580cc59f3a11bef58265bb"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "a58b6d098aed995a52e77e5fd3cfb0899219dfd1ee6d6b3a7497b3f2f77df52a"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
