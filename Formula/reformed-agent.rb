class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.10/reformed-agent-macos-aarch64.tar.gz"
      sha256 "a8462aa54dec2124d1ce8b8120969fe71dffcc677180e53468d9c7fdbe48496e"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.10/reformed-agent-macos-x86_64.tar.gz"
      sha256 "d4b3bed22516669522d7c61e2594806e2bcbac55ed506660da380b6b39265fcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.10/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "8931e9ed2aeae9ab3e3ba053c0adf98a1fbbeb96ea39df41e073d257679ac962"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.10/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "fca1a69bcd1792439d41c3b4a1127ab7ca5996f994025a3582dacece7f18a4f0"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_includes shell_output("#{bin}/reformed --version").split, version.to_s
  end
end
