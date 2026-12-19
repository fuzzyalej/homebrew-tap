class Lefteye < Formula
  desc "Native macOS markdown viewer and editor"
  homepage "https://github.com/fuzzyalej/lefteye"
  url "https://github.com/fuzzyalej/lefteye/releases/download/v0.2.0/Lefteye-0.2.0.tar.gz"
  sha256 "a5d9f5b3ae4071e8abc4274ee7d3ec1217ddc819c5258d8f96912e4fde5288cf"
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
