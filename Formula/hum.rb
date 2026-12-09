# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.0/hum-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "dac84d1468bcc3bf82bb73066454120eaef82c9fd75ef993d7228d7ab8f24392"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.0/hum-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "9910ae2982f3a19d2be248a377d66804dcf7acb4f7ff2368ea51de6ffe081aaf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.0/hum-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "825b0061001099af5dd4d8b8405e3d3db5c412ea0f427e0c2f4e57b80c48966a"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.0/hum-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "359f5d47fe05505dec18a9a463db3969f9a7a08792f56013bb541e3573e88bf3"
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
