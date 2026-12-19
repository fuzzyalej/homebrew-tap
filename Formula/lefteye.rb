class Lefteye < Formula
  desc "Native macOS markdown viewer and editor"
  homepage "https://github.com/fuzzyalej/lefteye"
  url "https://github.com/fuzzyalej/lefteye/releases/download/v0.3.0/Lefteye-0.3.0.tar.gz"
  sha256 "1f88dcda537cd98fbb96bf7e12a77d62dc136b6c19501da623e77d9ac9fee599"
  license "MIT"

  depends_on macos: :sequoia

  def install
    (prefix/"Lefteye.app").install "Contents"
    bin.install_symlink prefix/"Lefteye.app/Contents/Helpers/lefteye"
  end

  def caveats
    <<~EOS
      To show Lefteye in Spotlight and Launchpad, run:
        ln -sfn #{opt_prefix}/Lefteye.app /Applications/Lefteye.app

      If /Applications/Lefteye.app already exists, remove it first.
    EOS
  end

  test do
    assert_equal "lefteye #{version}", shell_output("#{bin}/lefteye --version").strip
  end
end
