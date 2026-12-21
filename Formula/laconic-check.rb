class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.14.1/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "182cb7524e3237083a5e6168bf3e4c8c03da2b2a5bfbc6754d98885c1352b6d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.14.1/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d4394370329cff1db0b26e612a9a0fe3811b66991a594e730967755121655b1"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
