class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.2/bigsister-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "4412482424fe067f5c1724b88567a019de49f18cb8b45dbf614dc0317109ca4d"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.2/bigsister-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "d1e0c5d1ddb183a80ff533fdb123da0499c99eeb6697ca413bcf4cbbc3618e86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.2/bigsister-0.6.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "34c3824d296308f0e3534de6b796618147eda1e688e3dce737f1b69bc110a7db"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.6.2/bigsister-0.6.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "964f05a769a2d1ef37ff5e994f3379d505f82233d9f7e56ac470d99ff235a3c8"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
