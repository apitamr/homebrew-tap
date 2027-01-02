class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.5.0/gitseeker-macos-arm64.tar.gz"
  sha256 "9a3d10bb3b09aeea4086cfc8c6f0276c619302dc09117fd5b1a10ef5cd20a3a0"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.5.0/gitseeker-linux-arm64.tar.gz"
      sha256 "8efcbcf7ab420802b6f75af84bab70ff4e00364475b1e52859a9e314bffd1d05"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.5.0/gitseeker-linux-x86_64.tar.gz"
      sha256 "ab2499ffb8da2635a61d7f1f97c15e360cd493a012a7a3bb8cfe2b4ee8dd2c7e"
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
