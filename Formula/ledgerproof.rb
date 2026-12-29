class Ledgerproof < Formula
  desc "Air-gapped SEC EDGAR iXBRL/XBRL financial statement verifier (Blood)"
  homepage "https://blood-suite.vercel.app"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/silverstein/blood-suite/releases/download/v0.2.0/ledgerproof-macos-arm64.tar.gz"
      sha256 "59a4f53c1fd8f6f02d7d3df8756534ead5c5faa39362bc96ae4cc956b30cd72f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/silverstein/blood-suite/releases/download/v0.2.0/ledgerproof-linux-x86_64.tar.gz"
      sha256 "5cc7a370a659632c1ac15c0225abe2a53eb3b5836b6edc0cdd446a61c373729b"
    end
  end

  def install
    bin.install "ledgerproof"
  end

  test do
    assert_match "PROVED", shell_output("#{bin}/ledgerproof verify")
  end
end
