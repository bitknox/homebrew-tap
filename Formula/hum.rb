# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.3/hum-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "0314c0f0176f5425ee6f46ca66f339f2f095a6ed929258586846650b130d5090"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.3/hum-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "e3f5eb86aa457cb058cc9dde8139aabb0a38b2d1d543e55312fbe0399c351265"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.3/hum-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfbdd5be9c6a07d3eef340b4ffbd91b43cfd14d7d6c92837af915f6d2460033c"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.3/hum-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36a68f2069f4745c785a035326487cf83c3482a5bef305ca9af0d3681f8a5737"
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
