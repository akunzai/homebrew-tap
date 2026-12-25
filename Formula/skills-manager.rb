class SkillsManager < Formula
  desc "Keep skills in sync across AI coding agents"
  homepage "https://akunzai.github.io/skills-manager/"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.0/skills_darwin_amd64.tar.gz"
      sha256 "7976c93e657613550d38b714fbfd032e935a0af88508604f00d21fa811032fff"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.0/skills_darwin_arm64.tar.gz"
      sha256 "7acf3727b879c4a2e1e2378de90678dffc20e679cb70082a6cdc948f588785bf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.0/skills_linux_amd64.tar.gz"
      sha256 "0d4fa509eb2af2b02da5d0a88371b8cf7210c045e5d7c48a6ef8f54748f2c506"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.0/skills_linux_arm64.tar.gz"
      sha256 "f4731dd41a71a2a2cf2c6f4ed709a2416d68e97e550328ed20939298f34d4a48"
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
