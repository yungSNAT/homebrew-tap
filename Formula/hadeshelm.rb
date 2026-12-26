class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.6.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.2/hadeshelm-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "ba1f4f687a305501454543c2aba2e90ee6b7a37f5f146c1eebb763884162cdee"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.2/hadeshelm-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "74ca09d967b8dbbf2e8e7ce9c3beb8865acef7cc34c566bb33fe04351ef69a1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.2/hadeshelm-0.6.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7906ef0a8f535cd6a288ca236212975e06dab4e06ec81bb922ebbad9e2436706"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.2/hadeshelm-0.6.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "061adc46ebafdee9002e38cd7caf6796c2166d1dd218f258997edc22e787bb26"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
