class Lefteye < Formula
  desc "Native macOS markdown viewer and editor"
  homepage "https://github.com/fuzzyalej/lefteye"
  url "https://github.com/fuzzyalej/lefteye/releases/download/v0.1.0/Lefteye-0.1.0.tar.gz"
  sha256 "327bd78e2ac05d366986bc1879298dfea7648ff020adba41c78f3cd35c52a4fe"
  license "MIT"

  depends_on macos: :sequoia

  def install
    (prefix/"Lefteye.app").install "Contents"
    bin.install_symlink prefix/"Lefteye.app/Contents/Helpers/lefteye"
  end

  def caveats
    <<~EOS
      To find Lefteye in Spotlight and the Applications folder, run:
        ln -sfn #{opt_prefix}/Lefteye.app /Applications/Lefteye.app

      If /Applications/Lefteye.app already exists, remove it first.
    EOS
  end

  test do
    assert_equal "lefteye #{version}", shell_output("#{bin}/lefteye --version").strip
  end
end
