class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v1.0.0/reformed-agent-macos-aarch64.tar.gz"
      sha256 "58af85e0134a25c7d1a8169ca07337aad7a0b27b3ce30904435e0e89d44339c0"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v1.0.0/reformed-agent-macos-x86_64.tar.gz"
      sha256 "f24adf4c805f177b0893bdba6bc90663208eab4b18a94a159683a559a0836782"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v1.0.0/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "d0024013adf877d4521b7466f7a381a158646f7ecccb2039fe0fc9d528de334f"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v1.0.0/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "57aa4bf2ac5847587af14c11c0f047e4159d612fa6b0442adda5070f9088181c"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_includes shell_output("#{bin}/reformed --version").split, version.to_s
  end
end
