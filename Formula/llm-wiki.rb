class LlmWiki < Formula
  desc "Git-backed wiki engine with MCP server"
  homepage "https://github.com/geronimo-iia/llm-wiki"
  version "1.3.0"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.3.0/aarch64-apple-darwin.tar.gz"
      sha256 "d8453ab89bac73a3e42de445e5f965f11d34b78314bd7ca602247644f574c642"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.3.0/x86_64-apple-darwin.tar.gz"
      sha256 "ed23cd7da5d0dc97672e793239d7d0ab8066579506e51e181bb60bf6d7f9b4b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.3.0/aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9adb323f87eefc2e57d581ab0c497bec17f1f862674f15cfb5f915e4b3e8ffb5"
    else
      url "https://github.com/geronimo-iia/llm-wiki/releases/download/v1.3.0/x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96f02ae7af90a0c11146c308f651b41d5ed077d52740ea543ba955fb3823e5a0"
    end
  end

  def install
    bin.install "llm-wiki"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llm-wiki --version")
  end
end
