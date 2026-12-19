class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.8.0/bigsister-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "5c77eb56d8a5b7728f7404ec187291798a880ee9c49dbcc23671ec1bd49227e0"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.8.0/bigsister-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "dc0b6513b3e0b36cd16feb8da6435c78b9b1c8ea79f7e9ff45d1379922cd0c7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.8.0/bigsister-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "010a2984fbc074e18fdce319ca10270abe702fedae9868ec54e6106147bf3fb0"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.8.0/bigsister-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc6459c8bb3bfcb1e3e4a124553ed7614ed56a350b427147227a2e7883c247bb"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
