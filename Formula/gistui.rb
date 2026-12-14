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
      url "https://github.com/akunzai/gistui/releases/download/v0.25.3/gistui-v0.25.3-x86_64-apple-darwin.tar.gz"
      sha256 "6723cac68aab9375fb3786e27e6431b3c136578b2bb894e7233450ffbf31d4b6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.3/gistui-v0.25.3-aarch64-apple-darwin.tar.gz"
      sha256 "aad020e36306cac5d7ae462d8b66ef91085e8a0d74b43a4f4afd04ae7e5089ab"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.3/gistui-v0.25.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01b52cfe062e445dbf18cccb45556b83de282e41d956390f3b11fbca6c15b1de"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/gistui/releases/download/v0.25.3/gistui-v0.25.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9b14432b9fe5ed70fe4d4dd1956acc2889c8c5e03b3d971701055a37c9a17ac"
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
