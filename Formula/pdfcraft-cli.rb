class PdfcraftCli < Formula
  desc "Command-line PDF inspector, converter, redactor and form filler"
  homepage "https://github.com/yungSNAT/PlutarchPages"
  version "0.24.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/yungSNAT/PlutarchPages/releases/download/v0.24.6/pdfcraft-cli-0.24.6-macos-universal.zip"
    sha256 "8aa627ba7c070b91d1b53b5379fdea80015fa1e0b26f911baa9a4e5b940c22a1"
  end

  on_linux do
    on_arm do
      url "https://github.com/yungSNAT/PlutarchPages/releases/download/v0.24.6/pdfcraft-cli-0.24.6-linux-aarch64.tar.gz"
      sha256 "582fb5c7d34fe882faf514c6f66f682e71132777356b8c7bd33a863baff8ea40"
    end
    on_intel do
      url "https://github.com/yungSNAT/PlutarchPages/releases/download/v0.24.6/pdfcraft-cli-0.24.6-linux-x86_64.tar.gz"
      sha256 "93db27cd5442016244c5b0685d1a2902b4b85abeef89f97d877ed9249f1cd8be"
    end
  end

  def install
    bin.install "pdfcraft-cli"
  end

  test do
    assert_includes shell_output("#{bin}/pdfcraft-cli --version").split, version.to_s
  end
end
