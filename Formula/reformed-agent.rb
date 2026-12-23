class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.3/reformed-agent-macos-aarch64.tar.gz"
      sha256 "a9ed85a54d2a1de03ac4f7488b5a5b51fe67584fd823df2049a1dc7941f8a7af"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.3/reformed-agent-macos-x86_64.tar.gz"
      sha256 "ae42c8f229a5691053e789a31abd32aa378118165c2ae189baa7199f6c7bf444"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.3/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "0d7b04268a2bb5589865e8079fb059835fd3791046fc9e4a1a80947468ac0b5f"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.3/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "4a59bb6ad38b271457a08715f2875ab7820778cb54e937e96783ef991c8a6f74"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reformed --version")
  end
end
