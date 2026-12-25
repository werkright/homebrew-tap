class Werkright < Formula
  desc "Connects your own AI assistant to werkright, a CLI and MCP server"
  homepage "https://werkright.com"
  version "0.1.17"
  license "AGPL-3.0-only"

  base = "https://github.com/werkright/werkright-agent/releases/download/v0.1.17"

  on_macos do
    on_arm do
      url "#{base}/werkright-macos-arm64.tar.gz"
      sha256 "c695e60af89602c90e8f42fe9d39766f717896fd9fc4abc5af8183ed40086072"
    end
    on_intel do
      url "#{base}/werkright-macos-x64.tar.gz"
      sha256 "4ab0bc000f245ed30543aa7498ad225047de7f37c5285d3570d485dd8ddeda7d"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/werkright-linux-arm64.tar.gz"
      sha256 "8992e454cf3e82c85568118a56069c1168ee55eb6c3a64a4a2e8cd0a9b5d0d6d"
    end
    on_intel do
      url "#{base}/werkright-linux-x64.tar.gz"
      sha256 "b25b1048e02ba8bbc8f7869bdd313badb0ec0b90a51e7522608dc75cd5161316"
    end
  end

  def install
    bin.install "werkright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/werkright --version")
  end
end
