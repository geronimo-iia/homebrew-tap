class LlmWiki < Formula
  desc "Git-backed wiki engine with MCP server"
  homepage "https://github.com/geronimo-iia/llm-wiki"
  version "1.0.2"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.2/aarch64-apple-darwin.tar.gz"
      sha256 "b53034d02bb5aaf027ea20c7152aa7cb1ac624c93cf8cf3f4e075f5665ea212f"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.2/x86_64-apple-darwin.tar.gz"
      sha256 "b35dce8f431f57b9400b6ddac6c1e27d8b64491c25e6b9a82d971ef095d1a2ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.2/aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92a443c0c78d6514f722b6a595ce5ab293598431f0f584bc43bdebf387b8766e"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.0.2/x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80f8e55eb555c4c92b27d4c4fcd20e7efaf117313bcd65bc3ede833ffdcdc2ca"
    end
  end

  def install
    bin.install "llm-wiki"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llm-wiki --version")
  end
end
