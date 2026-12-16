class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.12.0/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "dc4a34c70c8a239c4bb87362e31ff4e1be237d9a385652d81477c262ae69452f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.12.0/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2705be762f53dcd45cc18d22f18960099ba4a0ff99daabff6989cf22e798b1f9"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
