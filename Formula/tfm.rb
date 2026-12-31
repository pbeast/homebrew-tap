# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.3.0"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.3.0/tfm-macos-arm64.tar.gz"
    sha256 "7eb2e43b1572533b4318a4a378dadfe9dca7e649abf4f111622efad8c59f8b19"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.3.0/tfm-macos-x64.tar.gz"
    sha256 "71906bd349367a6b4d5a3173b75882e61784bf9df69b5b849a2ded7a072008e9"
  end
  license "MIT"

  depends_on :macos

  def install
    bin.install "tfm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfm --version")
  end
end
