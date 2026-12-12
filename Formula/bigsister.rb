class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.1/bigsister-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "978c0e169753f41bb8960deba5710b4aa99f5b4a9a82f63daf6d97df87dac277"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.1/bigsister-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "d9b72900d91895d78920708bbbcc1ca54707e9b05fbedbe4c1e654d8e5f02117"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.1/bigsister-0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c24113c0e85fd8a5cc410221578ce0342e3c0ec2642461ef7ca5d21a97ebf949"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.1/bigsister-0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "183ac562036b0b0f3de13b5257c8c78f9751f09f66e6e98cb1d602410eed03ec"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
