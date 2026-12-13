class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.3.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.0/hadeshelm-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "4a56ce3ad4e7b7d9b2044c5c372ffe318f729c53be0c5d0fae31934592d3061c"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.0/hadeshelm-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed7ea01c0da3a908f376b8a3ce1a4bad6cca62a7d59a8cea9fdce5f5400011fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.0/hadeshelm-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c25034702cfbf462b3e04ab49904f9619a1899cb75f8acdf4ca3c69db6b9fe6d"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.0/hadeshelm-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65bc04045f99952660a4050ea4bf0d8aac5589037d6c8aad0acdb34fd9bd6d11"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
