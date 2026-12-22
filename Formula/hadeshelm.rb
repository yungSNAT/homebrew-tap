class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.6.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.1/hadeshelm-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "107bd69f931975a4ca64cff3d08e39f5327366e7183b4c088eb80f6aa18af297"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.1/hadeshelm-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "5d31ffdae3215f60545f818713ad772277e82543f663c21c6a4c34fc73ca481f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.1/hadeshelm-0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "807982d2df8a5f3b7b6982366da0ec775fb297146867ba5b1a0303cc0327b765"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.1/hadeshelm-0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34a8d9b58d124b352684d285864ee4c0cbcd1b96cac4bce9fd431229302fc053"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
