class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.6.1/gitseeker-macos-arm64.tar.gz"
  sha256 "769c5668857032fdd0b4234d6186911d9741445c80e5a645da7654acf0ccdd56"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.1/gitseeker-linux-arm64.tar.gz"
      sha256 "68975f392012b1c16b9068b50f59018b73daaf4e40dfd8e1440e7bdd44c4635c"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.6.1/gitseeker-linux-x86_64.tar.gz"
      sha256 "6db7c20ee97acb23b2912976afb55cc5438e44b9415338b5342cee2591acd962"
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
