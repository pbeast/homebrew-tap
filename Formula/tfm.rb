# Written by the release workflow of https://github.com/pbeast/tfm. Changes here are overwritten.
class Tfm < Formula
  desc "Two-panel terminal file manager in the spirit of FAR"
  homepage "https://github.com/pbeast/tfm"
  version "0.3.1"
  if Hardware::CPU.arm?
    url "https://github.com/pbeast/tfm/releases/download/v0.3.1/tfm-macos-arm64.tar.gz"
    sha256 "1fb9e3d629e2ef277e13011915632cb55dc8862820371a163fbf36d6150f70d1"
  else
    url "https://github.com/pbeast/tfm/releases/download/v0.3.1/tfm-macos-x64.tar.gz"
    sha256 "06dde3659fda03eb28b91673d0c29d2f9d9f7b2efd47fcca7c146f4754edbae4"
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
