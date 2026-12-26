class SkillsManager < Formula
  desc "Keep skills in sync across AI coding agents"
  homepage "https://akunzai.github.io/skills-manager/"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.1/skills_darwin_amd64.tar.gz"
      sha256 "2911088a88820c6d35f2a08190b8627c23d22ba6113f6c2e295ee526485f6fb1"
    end
    if Hardware::CPU.arm?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.1/skills_darwin_arm64.tar.gz"
      sha256 "c93c5a8246c8ebdf085f26e7218561a41bb97671af1b6ab129d73513c7e462ec"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.1/skills_linux_amd64.tar.gz"
      sha256 "1fe6daf969b74b1c5e7126fba4af2d7f428902bb5fea1dcf4d8130be7210d848"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/akunzai/skills-manager/releases/download/v0.31.1/skills_linux_arm64.tar.gz"
      sha256 "18bccc062a224ec2d0fbb2789b93adfb40fc74af750b3e10b9f60c2fb4107dd1"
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
