class Kcm < Formula
  desc "Keychain Master - Secure secret management for macOS"
  homepage "https://github.com/tyom/kcm"
  url "https://github.com/tyom/kcm/releases/download/v0.6.0/kcm"
  version "0.6.0"
  sha256 "e55c7ec8c5e47082d6341fd0bb9b0d1ef2d961c76f36afdfc299340c925a1590"
  license "MIT"

  depends_on :macos
  depends_on "bash"

  def install
    inreplace "kcm",
              %r{\A#!/usr/bin/env bash},
              "#!#{Formula["bash"].opt_bin}/bash"
    bin.install "kcm"
  end

  test do
    assert_match "Keychain Master", shell_output("#{bin}/kcm help")
    assert_match(/kcm version \d+\.\d+\.\d+/, shell_output("#{bin}/kcm version"))
  end

  def caveats
    <<~EOS
      kcm has been installed! Here's how to get started:

      1. Add a secret to your Keychain:
         kcm add DATABASE_URL "your-connection-string"

      2. Add the reference to your .env file:
         DATABASE_URL="keychain://DATABASE_URL"

      3. Run your application with resolved secrets:
         kcm use -- npm run dev

      For more information:
         kcm help
    EOS
  end
end
