class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.14.0/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "0b23137617edeef0bfe975082fd0ae9bbb949a090b2fc593b53c5989a1a8120d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.14.0/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb0fb4ecb82afbbc541110d6735ea324c1c15ac94930297cf80068638e83fbe5"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
