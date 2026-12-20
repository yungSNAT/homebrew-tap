class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.2/reformed-agent-macos-aarch64.tar.gz"
      sha256 "e0b2ac808d3d3af1df1eb9a1f551685b63b5cbb8c5d948ed83b0499145eeb769"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.2/reformed-agent-macos-x86_64.tar.gz"
      sha256 "e5d3819a148d408305c6b1a0777f84f06b8a849e926bca6142aec9b5d4e8315a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.2/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "c060db699d5a106c556adfc46165f57da19f20fcf66cec3ee3ff300c16f8b683"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.2/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "db0a03146541d009ccd32724438021c7bc2a325058a66d57baacf3410136d1cb"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reformed --version")
  end
end
