class Hadeshelm < Formula
  desc "Prepare Australian Privacy Act requests to data brokers and track the replies"
  homepage "https://github.com/yungSNAT/HadesHelm"
  version "0.2.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.2.0/hadeshelm-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "dec0a631dbd9ff692c27ad1878b86db803fce53e451310003857dcd1b58e185f"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.2.0/hadeshelm-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ad8a1a5a734e773877a98f468f1791d673d919796213f9b9335ab2039248da5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.2.0/hadeshelm-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64f2efc29d4e95d6e33764f5fcb2a70ae7ee8ab8494ea45f438fc30413a70703"
    end
    on_intel do
      url "https://github.com/yungSNAT/HadesHelm/releases/download/v0.2.0/hadeshelm-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3966cdc05df5853dc575a94d564281566f275ac6a38988abf86c661dd5497e2"
    end
  end

  def install
    bin.install "hadeshelm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hadeshelm --version")
  end
end
