class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.15.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.3/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "9bd7325ef1bf5e0c9bca1602e2ee41bc9c306828a29f5339094dcc3b1970c5cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.3/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "358460eb83aaf9b14026c510d354e14b0c1cb8056dca4bdab6d3981b804c3a87"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_includes shell_output("#{bin}/laconic-check --version").split, version.to_s
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
