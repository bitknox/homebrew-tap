# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.7/hum-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "f69e0fd5045d0d15348f0d5fa8a1baf67da835d9ea64ad06fdec6f7007b10ed1"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.7/hum-0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "844289b343032aa2b3c53912010e1ad50af2f18c24f4c06fe2d23904bca3e8a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.7/hum-0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b3f8dac53dabafcc55bf0d666d1950ee0037755dd44e550083451a1f94e133f"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.7/hum-0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1376f5ff3a38482ede957e118f5443f27c6d72791459c3b1c1663ea695186e08"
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
