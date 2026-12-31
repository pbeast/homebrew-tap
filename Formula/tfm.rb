# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.3.3"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.3.3/tfm-macos-arm64.tar.gz"
    sha256 "25d5b651cf633fd2e1366a17418cd0e79dd51e1d7d40d2292f0fd569b976f364"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.3.3/tfm-macos-x64.tar.gz"
    sha256 "a5df1f9f10671b1a849c959db0f651b12d0888cb2ea118b830b0ac9ae4f75b99"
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
