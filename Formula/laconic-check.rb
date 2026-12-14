class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.11.0/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "c334ca891ccbce9440c51d73e38d407709672035551211ed6bf8b5de830220cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.11.0/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f728fea2004c2f4baecc710e86b1958430b49615ece606d7f9fe04ccb5962c1e"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
