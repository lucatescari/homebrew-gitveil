class Gitveil < Formula
  desc "Transparent file encryption in git (git-crypt compatible)"
  homepage "https://github.com/lucatescari/gitveil"
  version "1.4.0"
  license "GPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/lucatescari/gitveil/releases/download/v1.4.0/gitveil-1.4.0-darwin-arm64.tar.gz"
      sha256 "dbcbb6c26d1fb96d9273f49de5f1d4d7cfbc193a0334555b261d1faaa0c6b912"
    end
  end

  def install
    bin.install "gitveil"
  end

  test do
    assert_match "gitveil", shell_output("\#{bin}/gitveil --version")
  end
end
