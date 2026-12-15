class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.3.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.1/hadeshelm-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "08daac13eea249b15c6a5868347e0d968c8e3ae5746fff603011bb22101a0b93"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.1/hadeshelm-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "8df4f2816bcf8b422f1514966fcb6faa80fc4c541f229957909570bca9910f44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.1/hadeshelm-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c99b7e1a5031bf317b4029cb87ff5999c40aa4e7807278aca5e44f1f30352a7b"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.3.1/hadeshelm-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "274250bec2e2261e7b5151bd78b0312beee86c8215317c0eff1bc893f3b85fba"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
