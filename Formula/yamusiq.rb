class Yamusiq < Formula
  desc "Keyboard-first Yandex Music player for the terminal"
  homepage "https://github.com/razil3/yamusiq"
  url "https://static.crates.io/crates/yamusiq/yamusiq-1.5.0.crate"
  sha256 "ed384a36957d96f577e31be1daf8b3cba01fc263ff471d3c2c2a5766a5766656"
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
