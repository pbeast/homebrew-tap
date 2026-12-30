# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.2.1"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.2.1/tfm-macos-arm64.tar.gz"
    sha256 "c7e6942fca73fec93f68c189f919b83dc3dbc68769f042f732c9bfc4da1e7376"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.2.1/tfm-macos-x64.tar.gz"
    sha256 "b1cbc034d2fdcf150c19eca7cb989f1f8e82ec42c91a30acee034bee25be4e75"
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
