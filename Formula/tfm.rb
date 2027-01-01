# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.3.4"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.3.4/tfm-macos-arm64.tar.gz"
    sha256 "fe353889092247b03dfc2a8fdff2cc3cabcbdab16d4c463b7aff7b0fa75077a6"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.3.4/tfm-macos-x64.tar.gz"
    sha256 "19b431a06362f0f1bcd3069f0e35d9218278a9fea2aad57907fb810db89ab3ac"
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
