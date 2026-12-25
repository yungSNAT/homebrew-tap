class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.8/reformed-agent-macos-aarch64.tar.gz"
      sha256 "cde26047ab3240b9074ab6f3b37122234fe45f3a5fc4335833829a2771855924"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.8/reformed-agent-macos-x86_64.tar.gz"
      sha256 "a9c2ab0bebc050dcce9a3ad2e7d2924720e3e0dcb97b2a8291d64996f0d156bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.8/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "64d64367749cc7e18f15066ec4050dae80f136344e2ffa5f2109d4f07f477598"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.8/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "434c138a4240276cf212a81b674e31e16b01a7d3b5f078c86ab160e122588479"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reformed --version")
  end
end
