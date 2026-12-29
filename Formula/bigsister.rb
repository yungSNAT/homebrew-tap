class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.0/bigsister-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "42014de102b89cd718d44ddee6f905a7b9755b9d7c6b3b0407614066016cf965"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.0/bigsister-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "981ad4344218a73841c87dc1c6d048b0289edbce3b1e02d25aa87b9a4b1ae606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.0/bigsister-0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d748357fc185ea6e381bc25df372a7cca514f9a7244f04e24d29ebbe97c8867"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.0/bigsister-0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35ce8059729611b9e478499a9306920b2516a5cfa1ddec5e300c00626e36aee2"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_includes shell_output("#{bin}/bigsister --version").split, version.to_s
  end
end
