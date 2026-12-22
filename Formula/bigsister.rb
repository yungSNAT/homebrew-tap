class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.12.0/bigsister-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "2bcde0bdcb4bfdd97360cccbf6650176faa81653646e213e6942069e55703425"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.12.0/bigsister-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "4527e6d94a62ecc8748d9bded773ae0463883f4e8a024bfbef59545c546b5884"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.12.0/bigsister-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d33614628208549884a35cac88a3163217e03c24bf379ea098bba76e0bcaf463"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.12.0/bigsister-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20db5b0656019ec2cf56a0a4230ed76f19360c6269d2bce9f6f977d3f6d86df4"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
