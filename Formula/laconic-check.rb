class LaconicCheck < Formula
  desc "Flags Australian English and house-style candidates in Markdown prose"
  homepage "https://github.com/yungSNAT/Laconic"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.13.0/laconic-check-aarch64-apple-darwin.tar.gz"
      sha256 "ac70dbe3c628fa8b24844a5d3ec620667bb686252f7a1ad21db7a4aa1c1f7555"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yungSNAT/Laconic/releases/download/laconic-check-v0.13.0/laconic-check-x86_64-unknown-linux-musl.tar.gz"
      sha256 "48f08cacdea2d5e45d8a3e21766499138489f7e9e0e9997f83e48421deb82f07"
    end
  end

  def install
    bin.install "laconic-check"
  end

  test do
    assert_match "us-spelling", pipe_output("#{bin}/laconic-check lint -", "The color.\n", 1)
  end
end
