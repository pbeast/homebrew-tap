# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.3.2"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.3.2/tfm-macos-arm64.tar.gz"
    sha256 "145ab96f45d582829cfac91577c845ba2194ee0c59019de8dfab1082426b86c2"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.3.2/tfm-macos-x64.tar.gz"
    sha256 "20d8ed51c0658267d1512741e4b433c97cf0afaa217effcb0b4dbf21c99d5962"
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
