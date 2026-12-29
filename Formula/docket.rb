class Docket < Formula
  desc "Compile-time air-gapped local e-discovery vault & PII redaction gate (Blood)"
  homepage "https://blood-suite.vercel.app"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/silverstein/blood-suite/releases/download/v0.2.0/docket-macos-arm64.tar.gz"
      sha256 "3a54869bd276c3b290906cccda89e57e4ea9a8d14149c9787dc1d94c1bc9cb61"
    end
  end

  def install
    bin.install "docket"
  end

  test do
    assert_match "PROVED", shell_output("#{bin}/docket verify")
  end
end
