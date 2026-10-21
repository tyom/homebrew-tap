class Ungit < Formula
  desc "Download a repo, directory, or file from GitHub (or emit it as LLM prompt text)"
  homepage "https://github.com/tyom/ungit"
  url "https://github.com/tyom/ungit/releases/download/v0.2.1/ungit"
  version "0.2.1"
  sha256 "ccb86c0a90fab9d8377f86c2e003a6c28b46eed6a2e4630f6879e205dae5fea8"
  license "MIT"

  depends_on "bash"

  def install
    inreplace "ungit",
              %r{\A#!/usr/bin/env bash},
              "#!#{Formula["bash"].opt_bin}/bash"
    bin.install "ungit"
  end

  test do
    assert_match(/ungit version \d+\.\d+\.\d+/, shell_output("#{bin}/ungit --version"))
    assert_match "Download a repository", shell_output("#{bin}/ungit --help")
  end
end
