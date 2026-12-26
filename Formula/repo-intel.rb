class RepoIntel < Formula
  desc "Contributor-stats dashboard generator for any git repo"
  homepage "https://github.com/tyom/repo-intel"
  url "https://github.com/tyom/repo-intel/releases/download/v1.4.0/repo-intel"
  version "1.4.0"
  sha256 "9d875a5be9d1168ecd105087a295bf6a16366bd47c058d65e48c8c28180d8879"
  license "MIT"

  # No python dependency: the script is stdlib-only and runs on any
  # python3 >= 3.9, including the one macOS ships with the CLT.
  def install
    bin.install "repo-intel"
  end

  test do
    assert_match "repo-intel", shell_output("#{bin}/repo-intel --help")
  end
end
