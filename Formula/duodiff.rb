class Duodiff < Formula
  desc "Fast, cross-platform terminal user interface (TUI) directory comparison tool"
  homepage "https://github.com/akunzai/duodiff"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.1/duodiff-v0.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "3ab32e2f44fc97b4977be8282cc778852b55f629ea5a357f81c041e2a201bf6b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.1/duodiff-v0.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "48c376ecdad410ad4fd9133f422fa53429fef9647ecfde540065f2ef18ed0fd6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.1/duodiff-v0.16.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "273d23bd3f35f73c0d44681be08ef2ec86c002a62edccc8e4cad23ab6ab7a451"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.1/duodiff-v0.16.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8116a82c978555176ebf27e169b3be3abe5e2caaf13e7b977a485603a6b52e41"
    end
  end

  def install
    bin.install "duodiff"
  end

  test do
    assert_match "duodiff", shell_output("#{bin}/duodiff --help")
  end
end
