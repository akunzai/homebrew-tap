class SkillsManager < Formula
  desc "Keep skills in sync across AI coding agents"
  homepage "https://akunzai.github.io/skills-manager/"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.1/skills_darwin_amd64.tar.gz"
      sha256 "28e48688761c3fbe6577a23792f4f71b361545f09e8dfebc1c1edd713af059cd"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.1/skills_darwin_arm64.tar.gz"
      sha256 "addd3cbfb04fe83e65e9ef4b8ca12fcecfc7e093b72a7d82b3ceb699beba395b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.1/skills_linux_amd64.tar.gz"
      sha256 "30289d392c9ddd48e89c5f33aa8548e5f6be7ca6f7e9c8035d1d3fb89c1824fa"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.1/skills_linux_arm64.tar.gz"
      sha256 "dc365ebe22767ba1ccfd8d3664c46154351fbbb67c6ae1e7b002f0ba1de9e2cf"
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
