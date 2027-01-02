class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.6.2/gitseeker-macos-arm64.tar.gz"
  sha256 "a9736da7553ac463ae890b7a4203157d1768559f7a0cf5ef7ad2a50544087592"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.2/gitseeker-linux-arm64.tar.gz"
      sha256 "bb06784f3346b77be2d5d0d0e637542437806d32fa74016d907c19963f8a549b"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.2/gitseeker-linux-x86_64.tar.gz"
      sha256 "0cab752da3cb6f4491b2681dee7963adcc940a7a23d97a4523b8a2c21ed9a9fe"
    end
  end

  def install
    bin.install "gitseeker"
    prefix.install "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_equal "gitseeker #{version}", shell_output("#{bin}/gitseeker --version").strip
  end
end
