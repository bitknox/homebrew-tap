# Written by packaging/render.py in bitknox/hum for each release. Don't edit by hand.
class Hum < Formula
  desc "Your YouTube Music and Spotify libraries in one terminal player"
  homepage "https://humtui.dev"
  version "0.2.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.9/hum-0.2.9-aarch64-apple-darwin.tar.gz"
      sha256 "39093204375a4c2b14ccde24884be7e3441cf4475bfbeb6d75ba40a44833eebf"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.9/hum-0.2.9-x86_64-apple-darwin.tar.gz"
      sha256 "559e8fd54bc363720a1b49c39530a6694bc43d140879fe0a21d4133937982195"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bitknox/hum/releases/download/v0.2.9/hum-0.2.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3d12659c7b774f80fff1fd350f9250e317460709f0669c346d2265168ec2503"
    end
    on_intel do
      url "https://github.com/bitknox/hum/releases/download/v0.2.9/hum-0.2.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "085a9afeb314b2f0efbfb0ccd3602254e68cf55d8d22095f59bd5ca796a911d7"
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
