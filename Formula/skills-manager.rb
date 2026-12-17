class SkillsManager < Formula
  desc "Keep skills in sync across AI coding agents"
  homepage "https://akunzai.github.io/skills-manager/"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.1/skills_darwin_amd64.tar.gz"
      sha256 "e0def545ceb1693fdaad4935d98f85dcb4c9c061209906d351d4619f520055a0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.1/skills_darwin_arm64.tar.gz"
      sha256 "76e065fb48e30689f832bdbc06c34267157ab38730127c73c5c7b0104cda7639"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.1/skills_linux_amd64.tar.gz"
      sha256 "4c78aa6f8cb0e845752984d571d58dbea3e8b1aa03c94afc3986a2fe5f6d0f1c"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.30.1/skills_linux_arm64.tar.gz"
      sha256 "31291a1b0f5f28615be568024b485bdb6758545ec1d0f8ff2aa6b63f6f80330d"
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
