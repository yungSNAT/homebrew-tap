class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.6.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.0/hadeshelm-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f7d25817cc2363b49d4947fbb0c0ddd74742e9692d2a056777cf0c58b290743e"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.0/hadeshelm-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "dbf0b87f75a45efe1569701baa44c0b8a2c9e3d95cbe7889c13d170407eaf7ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.0/hadeshelm-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7aea31b371243b8a80c1b729973147332fad824bc92a6aff2f65d07429d09c2"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.0/hadeshelm-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50687a0837f13306bb4895c397513ba1324abbb107a0156a838e76e1b809bc18"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
