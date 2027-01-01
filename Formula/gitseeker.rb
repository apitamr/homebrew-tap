class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.3.0/gitseeker-macos-arm64.tar.gz"
  sha256 "dc88fa4fe9d0a55835e44cbf3608d0aa285535705205190c4c27cad0d71f65f0"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.3.0/gitseeker-linux-arm64.tar.gz"
      sha256 "afc4a2aca0d363d9aa84fec14fc96b1c32d41efa41c3c56afbdffd955e1162ef"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.3.0/gitseeker-linux-x86_64.tar.gz"
      sha256 "078fef7b8ed2f55cc56f03989bc6355e44f8be112c4886bdab8a789a22b6ed4a"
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
