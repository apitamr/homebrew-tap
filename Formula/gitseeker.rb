class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.1.0/gitseeker-macos-arm64.tar.gz"
  sha256 "d63c94b80c024d504d8ae7731be751936284389c8d19c293014f80889a711d18"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.1.0/gitseeker-linux-arm64.tar.gz"
      sha256 "a460ef38c871a65f076042c07c454eea873a2437f0b029d55490344c2c405987"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.1.0/gitseeker-linux-x86_64.tar.gz"
      sha256 "87f64cc037b65eb22d46839e22e215748ee0203c3d441dec6cddde6420b6e226"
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
