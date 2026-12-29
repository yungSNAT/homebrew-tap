class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.6.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.3/hadeshelm-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "47ea51347474d6b5719712ea3852401362a70bc0c167c29bc33503c3b8a7bacb"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.3/hadeshelm-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "d831bff935092f24bb150489235b3c11a8ec64c1f989aeb2e059970856ce9480"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.3/hadeshelm-0.6.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c2850e158e02b4215fb90360e4348c67f113b644135e2ef4b531886b1beb4ef"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.6.3/hadeshelm-0.6.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29ae3506b134f2e0e1fa546a4aac11f0d6c7e206cf00791b50a5ac5a8934bb83"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_includes shell_output("#{bin}/hadeshelm --version").split, version.to_s
  end
end
