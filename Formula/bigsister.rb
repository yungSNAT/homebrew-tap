class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.9.0/bigsister-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "2dc14aa7c62a6ab71ecd2bfa71355ea0e9a7a9f8c4ad0d562f7bbee98fa6c588"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.9.0/bigsister-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "1f578cc9a5d40ef69528198f3f5ca311db1bd550316d1b0fcd23a8b20370cd9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.9.0/bigsister-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5942caa5815a72794b0fa32ae1cc86efd073d6decbd49b9dd5dc735635c47e3"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.9.0/bigsister-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3f04f27f4a2e2ff9cf3a10049e7509ddff3ef6917716c784b3e8e14de5c4115"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
