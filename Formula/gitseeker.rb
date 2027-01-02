class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.6.0/gitseeker-macos-arm64.tar.gz"
  sha256 "a25bafe00058105a50cc1416d70180a44cbec2e34e306cea1518fd91e8a14ea4"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.0/gitseeker-linux-arm64.tar.gz"
      sha256 "1da6aac74efa919a2bcd0ce6e9db6a3bea82840183dd463879274bd71d08c477"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.0/gitseeker-linux-x86_64.tar.gz"
      sha256 "b13bafd9c8ba0e9062a728f1ecc1111a54e28ebe549c5b22caeb009d277be6dc"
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
