class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.6.3/gitseeker-macos-arm64.tar.gz"
  sha256 "d4463b072c98c95898a82619bde8504a177385d3f2b9db533d84a2db321f57a7"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.3/gitseeker-linux-arm64.tar.gz"
      sha256 "ddb785811f2b9169ecea176c2cd08cb5fce9773dcf8454eeab51e20a7cb62a20"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.3/gitseeker-linux-x86_64.tar.gz"
      sha256 "bdbd3a73ec8ad84191a80fc85ec14222659fe3344d5a26093c32bd393a00b9ce"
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
