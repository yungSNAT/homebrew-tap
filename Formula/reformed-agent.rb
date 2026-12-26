class ReformedAgent < Formula
  desc "Rust port of Hermes Agent, an autonomous AI agent with no Python or Node.js runtime"
  homepage "https://github.com/yungSNAT/reformed-agent"
  version "0.25.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.9/reformed-agent-macos-aarch64.tar.gz"
      sha256 "14ed996e0595f035962852adf92ad3398e8e59f6370830739cfce4378abd4f15"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.9/reformed-agent-macos-x86_64.tar.gz"
      sha256 "7cef36e987a328dff9c9e7b8949a546e23a071297f71037258fba82f30b47a38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.9/reformed-agent-linux-aarch64-musl.tar.gz"
      sha256 "3db6184d7ae267cac890bae2a52045fc0f773b34940be35aa248ff1ca74d8699"
    end
    on_intel do
      url "https://github.com/yungSNAT/reformed-agent/releases/download/v0.25.9/reformed-agent-linux-x86_64-musl.tar.gz"
      sha256 "43a700a932147a8b417ada019bc43eae43d0c4351f4a5a6f56cb52966fbddd9a"
    end
  end

  def install
    bin.install "reformed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reformed --version")
  end
end
