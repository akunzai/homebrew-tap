class SkillsManager < Formula
  desc "Keep skills in sync across AI coding agents"
  homepage "https://akunzai.github.io/skills-manager/"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.0/skills_darwin_amd64.tar.gz"
      sha256 "39f8c87093b8136a0e43eadb6feaaceaad458cf5b82e5378938daa5146d888c6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.0/skills_darwin_arm64.tar.gz"
      sha256 "008f3840b83962ce3d4dd64c91a67d5365e54afbf27806f804f4e6f944a2e588"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.0/skills_linux_amd64.tar.gz"
      sha256 "26121055e8529cffd50f1a2528bf27cb2a8ab7b691e21489386ee5efa733535f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.29.0/skills_linux_arm64.tar.gz"
      sha256 "65727ae531e80eecbeb6ae46e121d9204a9ce819dba8b9cb97b21159cf2c3ed8"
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
