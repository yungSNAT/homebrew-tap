class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.1.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.1.0/hadeshelm-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "97f15e9fc2713b2da8522dbdbbb08acec20340c6455ee53e33961551f628f55e"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.1.0/hadeshelm-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "2d564dc9e5014739bdd97ba61081818c696f2413a2c00a3d8b20858a66cbea87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.1.0/hadeshelm-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "833377be8a0e336abc73ac20149252932d6207a2492fcb9e3f8abde3385065e1"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.1.0/hadeshelm-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "402732b1f96a5b5a12f1ffa2c00bbce36fef2314bd2c9334b00d0a32777db5e2"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
