class LlmWiki < Formula
  desc "Git-backed wiki engine with MCP server"
  homepage "https://github.com/geronimo-iia/llm-wiki"
  version "1.2.0"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.2.0/aarch64-apple-darwin.tar.gz"
      sha256 "5f4206a07497818055433902a2196d38a0d5593c7d9ebb06717289f60372e76f"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.2.0/x86_64-apple-darwin.tar.gz"
      sha256 "c4a97ea6674a37e0213bfd9343f1404e31450c199b13ad80e003a9da40803ada"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.2.0/aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79685497a92902c333d6bfd344346c59d5f56cae3b37ea6b0fa40b7e1e807a44"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.2.0/x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5ee76aa0181d30fda73b3bc893870f46d9535069501d2538fe4d285ba38d446"
    end
  end

  def install
    bin.install "llm-wiki"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llm-wiki --version")
  end
end
