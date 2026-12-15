class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.7.0/bigsister-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "cfbcaa5e20ad8e5cc0e5ec3bd6fd46d8c2659856e94657f11d291b2744c3cefe"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.7.0/bigsister-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "f83136cfb2faed45c6ab84835c66abc8fb206acefd1a773b10e47209295380e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.7.0/bigsister-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b359df1806f8a7f7537a9f7121f28967a0044aed7bf46a7673baa0c6d441407"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.7.0/bigsister-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c8a6fb73f9ba9e7a506b3cf124fb251281528974fa4a3e4e3511ff5294304d7"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
