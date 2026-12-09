# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.1/hum-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "6b7fb54691edc852ac672ca0e1dcfb9fd7b093f348fdb4fb04dfa49da290d557"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.1/hum-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "50a462a7dd3667d0be1229cd89304b363c6924f666967ca2f917d86451a5a122"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.1/hum-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f82b3a97e0a092f8b25b1d0272dd07039002e1bbfaf1957b19e3dad026f596c"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.1/hum-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f92c34a8603a7db7931bb489581ba4e1ccd1a15bb5bab8dd5a715bc9b489545b"
    end
  end

  depends_on "deno"
  depends_on "mpv"
  depends_on "yt-dlp"

  def install
    bin.install "hum"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hum --version")
  end
end
