class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.1/bigsister-0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "2977a7ba28f359678be966a68603743c11bec496760e893e3102744e04a8a4d5"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.1/bigsister-0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "fd8acf39e6e8ab354de7d9b07d91ca6ae2729bd9293410af971fe0ea229b93a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.1/bigsister-0.14.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1a6d68b5c3a4c5b8e5f7e24d168174a7e7efc859cea4eddfc2c5bfcab4302efb"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.14.1/bigsister-0.14.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f58a95aaeaad54a5ea2232396b7c600717f7c3278b19107cfa4745e476aa565f"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_includes shell_output("#{bin}/bigsister --version").split, version.to_s
  end
end
