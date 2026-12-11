class Duodiff < Formula
  desc "Fast, cross-platform terminal user interface (TUI) directory comparison tool"
  homepage "https://github.com/akunzai/duodiff"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.0/duodiff-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "09e2c1d01cd33540045bb2ea614dcf464716d2ff5faaee511ac2bb4de76191aa"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.0/duodiff-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "24c46364720f6b8dc967fb0c1894208151a529fe910cb4809c9e97e8178b8d80"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.0/duodiff-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a0b3f8fc60f9c7d97b0244e4dd89d1a81e9d39e0a97d61b1a5b2ee7bbf885eb"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/duodiff/releases/download/v0.16.0/duodiff-v0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05f7e55c4b20d81817f6ed60fdc5013d221ae981c21fb1225a46ffdce8a2faeb"
    end
  end

  def install
    bin.install "duodiff"
  end

  test do
    assert_match "duodiff", shell_output("#{bin}/duodiff --help")
  end
end
