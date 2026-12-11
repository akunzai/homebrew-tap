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
      url "https://github.com/akunzai/gistui/releases/download/v0.25.2/gistui-v0.25.2-x86_64-apple-darwin.tar.gz"
      sha256 "463befccca20b2600b19e9a22b93300cc93b9adc693ba5a1771912305ed92848"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.2/gistui-v0.25.2-aarch64-apple-darwin.tar.gz"
      sha256 "1b6790edfd590c229b23faea80c85c19b794d27ee1f0b23fa47fa882f31c7382"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.2/gistui-v0.25.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fc54ecdaeaf0cb442219dc56080ad2e0a4af2e59ba80f7dd5a2d89cdbf1a833"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.2/gistui-v0.25.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba2d921d490d8d2cc0f2d1495ec5d968562afd8dee690e25b9fbbb8bfb1bc33f"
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
