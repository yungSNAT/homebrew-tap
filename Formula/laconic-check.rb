class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.15.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.2/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "38bfc8975101d76ffe3d06a9bca390f3bf14d549cbea980e5be8c823783aa84c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.15.2/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "258f062a180a9bfd86aacb212970b4c7de4bb06c6e86cb6bb6b55fafd0f4ac4d"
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
