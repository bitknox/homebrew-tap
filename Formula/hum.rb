# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.8/hum-0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "54fe3fc63d6249fbf6ae6ae9fb5aafacaedb9fcab44aa3670e8b409c3e74b981"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.8/hum-0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "2e14647e7452c411001877d82521b9668a222951534047c6b90b16d6bf3fbf59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.8/hum-0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6db197165af03fdeb8be9b88cae7f537fa985db1903131497d3bb8d2d80a3689"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.8/hum-0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "943a11a812da80993f053c815211b1ad3530800bd74bae7442bf893a576c15f3"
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
