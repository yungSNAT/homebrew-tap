class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.5.0/bigsister-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "93d72becf099ceb3912a9b793465652d68389fa7cbff0c9f56595dae9065cf2d"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.5.0/bigsister-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "2a1e621662c628aba06905dd3b291a8ebab363e29f99bdf71212bfd22672d771"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.5.0/bigsister-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "400609a78e091ce3d63202c66a570bba42c7dc3df3efed16b468de0f2f73a4c7"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.5.0/bigsister-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "62eea1945dc67839923b383e84bf17787d179ccc5496577c8675bb8bd2d6e375"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
