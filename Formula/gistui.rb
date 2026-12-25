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
      url "https://github.com/akunzai/gistui/releases/download/v0.27.0/gistui-v0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "e20a74386081ee556957f1df0995eceb4d0b26741634739fd23d273341302c29"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/gistui/releases/download/v0.27.0/gistui-v0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "d14f7a03dc5ed9af200549cf47a4fb62eb6dc7f83d422e2dd5cec9966dc3f02b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/gistui/releases/download/v0.27.0/gistui-v0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a33b8a8c418649f8f9d8b2535bfb483743e8c4267cadeba62416c8edc7d6c54"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/gistui/releases/download/v0.27.0/gistui-v0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb957f0b3395e7f2889511eafc0f5c4b674c87eaa4423f1c499ecf2c0f379b15"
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
