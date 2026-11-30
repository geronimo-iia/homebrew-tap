class LlmWiki < Formula
  desc "Git-backed wiki engine with MCP server"
  homepage "https://github.com/geronimo-iia/llm-wiki"
  version "1.0.3"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.3/aarch64-apple-darwin.tar.gz"
      sha256 "447a25db011ce431f24e5c6032f3917b209c8f1c110ecbad6b67060ff27f2c98"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.3/x86_64-apple-darwin.tar.gz"
      sha256 "1e652db76705a15a6d4e06bdeb5e712fbc41b0e52805038430b5d5a729fbbbd2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.3/aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb99cad2666413e41e9684bd9cf5a111aa9ef38d6597c59d7a00dcac024a0bb7"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.3/x86_64-unknown-linux-gnu.tar.gz"
      sha256 "530249b00163f9045134d6046247523124ced4a6295bb93f23142b25a6b2e54c"
    end
  end

  def install
    bin.install "llm-wiki"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llm-wiki --version")
  end
end
