class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.4.0/gitseeker-macos-arm64.tar.gz"
  sha256 "716aebd80ff919dd0745a4a8ee4949ee0371751c8d4d80166ee310707ebb5957"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.4.0/gitseeker-linux-arm64.tar.gz"
      sha256 "571abe52bbb77ebd8d5f34b30900694f5bafdbeb8208d8912235e753ac1554c5"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.4.0/gitseeker-linux-x86_64.tar.gz"
      sha256 "f4415e4c210b8cf154e10be7662b4382256127b84a0fb55d20512480660d1b40"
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
