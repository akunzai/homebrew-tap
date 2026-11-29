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
      url "https://github.com/akunzai/gistui/releases/download/v0.25.1/gistui-v0.25.1-x86_64-apple-darwin.tar.gz"
      sha256 "0bbfb0410d722052782f3e134b2330a2dbde426d312b35eae0b967e3470d87a3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.1/gistui-v0.25.1-aarch64-apple-darwin.tar.gz"
      sha256 "aeb9ded06f4c2d72c3be63add1ec9acee576f017fd728b24310efc12f743aeb9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.1/gistui-v0.25.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f5a8e97b03c16567810eb1c1f43c89dfbfa18b34de5e4293f3cb45f7fa97e81"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.1/gistui-v0.25.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f69ab668d50168320447091c94af183834cea5c71bef1a2c5b060abf402e066"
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
