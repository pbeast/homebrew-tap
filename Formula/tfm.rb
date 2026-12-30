# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.2.0"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.2.0/tfm-macos-arm64.tar.gz"
    sha256 "97f2183cfc5f7e0c1a7d57c19d6cd116e62310e94322ec4cccaadd62ac7dc437"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.2.0/tfm-macos-x64.tar.gz"
    sha256 "7c26d4dbdf10a3d63dc98543ceaec83ac86aeda375e8e4c1e9223e9b3b22475a"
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
