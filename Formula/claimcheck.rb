class Claimcheck < Formula
  desc "Air-gapped Healthcare X12 837P/837I/835/270/271 scrubber & simulator (Blood)"
  homepage "https://blood-suite.vercel.app"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/silverstein/blood-suite/releases/download/v0.2.0/claimcheck-macos-arm64.tar.gz"
      sha256 "88ef616aeca64ec7cd234817975852b2fe9c046f64803dfe21fac5d805af31c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/silverstein/blood-suite/releases/download/v0.2.0/claimcheck-linux-x86_64.tar.gz"
      sha256 "433e9e49d7c92f585a5f470b0643c1898043e7e031b89c5ded8eef700e6b41d3"
    end
  end

  def install
    bin.install "claimcheck"
  end

  test do
    assert_match "PROVED", shell_output("#{bin}/claimcheck verify")
  end
end
