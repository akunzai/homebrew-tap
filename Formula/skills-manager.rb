class SkillsManager < Formula
  desc "Keep skills in sync across AI coding agents"
  homepage "https://akunzai.github.io/skills-manager/"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.0/skills_darwin_amd64.tar.gz"
      sha256 "f4ebe20335bf81a813e6307ac88a02697a80cb1b7f9e8562a3172fcd942b2a35"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.0/skills_darwin_arm64.tar.gz"
      sha256 "6a5691d7a08efed809edad3a10eae132842d0ce614f06832b3e68eed901496a0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.0/skills_linux_amd64.tar.gz"
      sha256 "be933163804c52b05b80117dec1b72d7fb31b126fae3cf0adee4adcb5bacbb5d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.0/skills_linux_arm64.tar.gz"
      sha256 "0e01c50b241f1a8b1f112c49f5ca598b9a302455be06344c1087bc902b65354f"
    end
  end

  # homebrew-core ships a different, Node-based formula also named "skills"
  # that installs its own `skills` executable.
  conflicts_with "skills", because: "both install a skills executable"

  def install
    bin.install "skills"
  end

  test do
    assert_match "skills-manager #{version}", shell_output("#{bin}/skills version")
  end
end
