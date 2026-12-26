class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.15.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.1/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "df56e6893a4ba2e9c3c2251313a8287105ac4963ab75a086299ecdff3be96060"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.1/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35dd29699f503979f4b58c2dc16103d9ab0c8243d5e12a0a01285ba0f868a8b8"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
