class Bigsister < Formula
  desc "Find where your coding agent's tokens go, from its own transcripts"
  homepage "https://github.com/yungSNAT/BigSister"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.11.0/bigsister-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "357b01465841c298ef1fbfbe9576b24d3801ce460439e0e7f4006b97d220849b"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.11.0/bigsister-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "91e3ba582bef70ff9c51b8b6aff3e7cf7da1ae9c5e149b42056b649663ce7c51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.11.0/bigsister-0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a955a0f9974819fbd1ad82d7840a808abb7da24ef9d3690494caa28a2577429"
    end
    on_intel do
      url "https://github.com/yungSNAT/BigSister/releases/download/v0.11.0/bigsister-0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e79731a212d5a3ca7647e090572abd24c31fc0c2ffa74c5f26bcfa662adb0003"
    end
  end

  def install
    bin.install "bigsister"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bigsister --version")
  end
end
