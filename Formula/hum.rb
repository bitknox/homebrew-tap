# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.1.0/hum-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "8b086e905ffb395b7192168eb5319fea8145d4359e0c96cbc4b382411afb132d"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.1.0/hum-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c61d71dcc2c44a4127295b79e94aa8c679ed7f5def3f85647f618967bc0f076b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.1.0/hum-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b413411d7d4e717d4435c4dbb197ba8e720a0d3f77a690e606b4ecf764d53206"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.1.0/hum-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "429b3d1505ffcfe0391f3c7de1daba925680aab2b36af8bbf59efbf714967988"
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
