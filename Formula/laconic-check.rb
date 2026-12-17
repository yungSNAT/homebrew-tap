class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.12.1/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "e0d05ba1ad3473b7c45e55332d824dc104494b3bfec6f96b3d35a06cff470e5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.12.1/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4466e42ad87d18a1db567ddb3d1962ad02636cdfbb016136be2425144d4f46db"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
