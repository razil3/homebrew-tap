class Yamusiq < Formula
  desc "Keyboard-first Yandex Music player for the terminal"
  homepage "https://github.com/razil3/yamusiq"
  url "https://static.crates.io/crates/yamusiq/yamusiq-1.4.1.crate"
  sha256 "a464f723390b4f3a301b3b36666029f43819e04da2b0ad660765391d97ae7bc4"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "ffmpeg"

  on_linux do
    depends_on "alsa-lib"
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "yamusiq #{version}", shell_output("#{bin}/yamusiq --version").strip
    assert_match "--offline", shell_output("#{bin}/yamusiq --help")
  end
end
