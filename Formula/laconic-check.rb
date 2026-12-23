class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.0/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "584d761c775185368055746f97b8dcf2a22a4e95a8c14af24adbd7dbf2d7a33d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.0/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0aedab34bc2a85c8a3778b92023ad2f9b4176b54d04a789d69aac60bbb4eebe2"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
