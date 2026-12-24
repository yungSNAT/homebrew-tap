class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.6/reformed-agent-macos-aarch64.tar.gz"
      sha256 "c621226975b9cd8c5d7c75da7b3d20e5e5e082b11fbdc5dcfc15604411b3517e"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.6/reformed-agent-macos-x86_64.tar.gz"
      sha256 "fe008553a536552ae0c0bc9581b2c6e22e1f9c6af3059412132c2b80e0134be8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.6/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "fea11813f38f097b12c2f45a4a7740342664cc9e018301cdc5b896de8c1e3533"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.6/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "9f0e05be69af24526e36999a0e44736926fbaa82e7fd2c8a1f47896f2a5212dc"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reformed --version")
  end
end
