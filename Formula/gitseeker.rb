class Gitseeker < Formula
  desc "Terminal UI for git with vim keys, side by side diffs and staging by line"
  homepage "https://github.com/apitamr/gitseeker"
  url "https://github.com/apitamr/gitseeker/releases/download/v0.2.0/gitseeker-macos-arm64.tar.gz"
  sha256 "a801a969302ee37e31910413d6c3fd9bfcf57740a5dd7a591ee907ec932d9e59"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.2.0/gitseeker-linux-arm64.tar.gz"
      sha256 "918fb37d3673d268ac253386f4af6bdae55edc92fc084472076bcab3e19bd65a"
    end
    on_intel do
      url "https://github.com/apitamr/gitseeker/releases/download/v0.2.0/gitseeker-linux-x86_64.tar.gz"
      sha256 "7d11556d647d424d86f06b8ca931e122145e38c6ae0354d006010aa0b055600b"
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
