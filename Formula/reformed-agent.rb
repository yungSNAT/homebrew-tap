class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.4/reformed-agent-macos-aarch64.tar.gz"
      sha256 "2a10d1db2adfa1a193334141008557b77653bf4357e8cf95a0a8edf174dbdc6e"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.4/reformed-agent-macos-x86_64.tar.gz"
      sha256 "e464a9b4ae0aaff45966ad20eddd79fea5ea86567489e86030ea686552f216b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.4/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "5631eedf43f2aa197ce2294abd8d0f69f2625cbd02804032eee72ade9771d2d5"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.4/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "e6def278af875c3500facfacbe21fb3471f37548ff7beaafce9826af7b6fd1c8"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reformed --version")
  end
end
