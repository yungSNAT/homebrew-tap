class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.11/reformed-agent-macos-aarch64.tar.gz"
      sha256 "658de78650978346385d08408b83bb71bf610fde149e0c4d4251b68e9e4b5b73"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.11/reformed-agent-macos-x86_64.tar.gz"
      sha256 "575f0d84d416bcc0c057c93f4e5d908f27194087900635639064a77473c54976"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.11/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "0016a6068ea4675c7bbd38bdf110942bf9435d972c8d0cbb61c37e662dd1fab2"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.11/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "5838a67007d247015c43a25d158974ea592e4b44c15f69c7e82bdef66a636088"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_includes shell_output("#{bin}/reformed --version").split, version.to_s
  end
end
