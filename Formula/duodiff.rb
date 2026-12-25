class Duodiff < Formula
  desc "Fast, cross-platform terminal user interface (TUI) directory comparison tool"
  homepage "https://github.com/akunzai/duodiff"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/duodiff/releases/download/v0.17.0/duodiff-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "63efcbbc0c3d6f92a586043c2872c9418b22a67a0fc01ed82638b76661184b61"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/duodiff/releases/download/v0.17.0/duodiff-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "b94dd0b1ac5f667f032a393d545dd17c02d1941e04149db5f134f72803043773"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/duodiff/releases/download/v0.17.0/duodiff-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fee350bb1500c14799516be795bf5b676a252eac88309636384c067756abbcd5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/duodiff/releases/download/v0.17.0/duodiff-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f01214e810469be1c71860d066b5e60f9335ddc54c4dca5cbf6329f148839b3"
    end
  end

  def install
    bin.install "duodiff"
  end

  test do
    assert_match "duodiff", shell_output("#{bin}/duodiff --help")
  end
end
