class Gistui < Formula
  desc "Terminal UI for managing GitHub Gists"
  homepage "https://akunzai.github.io/gistui/"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  head do
    url "https://github.com/akunzai/gistui.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "gh" # gistui shells out to the GitHub CLI at runtime

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/gistui/releases/download/v0.26.0/gistui-v0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "2bbe4595c441e1ffcbc968e03d14c239da738e40cc18a313da1af309f5b6abf5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/gistui/releases/download/v0.26.0/gistui-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "25eae0ad4a7ebf6ca06cf04e9f7d5a1f958452ec98a1431c1ab13d04ed450a8f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/gistui/releases/download/v0.26.0/gistui-v0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e080dfaea601c9ff4a3aa1801e7e213a41dd01d1f9e6917caaba33d4a1297eee"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/gistui/releases/download/v0.26.0/gistui-v0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e914d62991a3e193f8ac0fb9c06df16c27755ec588bda9c194796fa152dc150a"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "gistui"
    end
  end

  test do
    assert_match "gistui", shell_output("#{bin}/gistui --help")
  end
end
