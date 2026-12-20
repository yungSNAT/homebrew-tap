class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.4.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.4.0/hadeshelm-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "58138128e859933e4a2f6f70bc415d1270316a507f039ee9e880972f13c63ff5"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.4.0/hadeshelm-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "49097520873dd1272248f1e78115b51bf5e903e1e7100c72ae281aaa336c3dca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.4.0/hadeshelm-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "59b4ca1b41eb86aac52781f0d428b2478575308a1b78c7bca377d6050c34200e"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.4.0/hadeshelm-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1868df39f3775347eebefd3bf25ca1d00eaefc222419cc5b37dd1e7cc056e5db"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
