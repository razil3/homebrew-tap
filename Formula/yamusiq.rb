class Yamusiq < Formula
  desc "Keyboard-first Yandex Music player for the terminal"
  homepage "https://github.com/razil3/yamusiq"
  url "https://static.crates.io/crates/yamusiq/yamusiq-1.4.0.crate"
  version "1.4.0"
  sha256 "db69fad5d6136e1d48cec6d0c2fbac5431af40bc232683edebf503d62aa1bac7"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "ffmpeg"

  on_linux do
    depends_on "alsa-lib"
  end

  fetch do
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "yamusiq #{version}", shell_output("#{bin}/yamusiq --version").strip
    assert_match "--offline", shell_output("#{bin}/yamusiq --help")
  end
end
