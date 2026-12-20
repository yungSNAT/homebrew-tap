class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.5.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.5.0/hadeshelm-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c3ea5ca8ea23dfb3a3e90299bd412d4eb66c3bb2cc41f79a2b0eac0f7468f0a4"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.5.0/hadeshelm-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "c1afcb40565dfc2c210f4ea32d58a6304e45ffea24d34021e2fd4b2341bc3f08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.5.0/hadeshelm-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b546e0db1ceb8e8d0d23ba0cb02b01ee874a061e505fb7c138fd0051ae87c2c5"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.5.0/hadeshelm-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de9cb5a41f26e0c9b802f59c90aee9aab2e2702250e440b02a269442e7f42b86"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
