class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.13.0/bigsister-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "2201c3cd961d32ce41a7ea4bed0bc1bd69b04d7d9aeda374ed592facb7aafff4"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.13.0/bigsister-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "cd10711be5f3b674f6ff9d60d2b9ef6eb2ba82d65cabb5391896bd5b9938372e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.13.0/bigsister-0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5ffb4a42cb313e67ebb46b752386a7b2788c3176cfc93f0b7a6d128d87ac7de"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.13.0/bigsister-0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aa4132a5f777c918497f1a39a56250b27901e6d7493bc5e68334862fb0229751"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
