class Converto < Formula
  desc "Shrink the images and videos in a folder"
  homepage "https://github.com/brzzdev/converto"
  url "https://github.com/brzzdev/converto/releases/download/v0.2.0/converto-aarch64-apple-darwin.tar.gz"
  sha256 "112a8c5658f44ad603765ea2a5351e1d5d00893d547458baffeabeefc2042062"
  license "AGPL-3.0-or-later"

  depends_on "ffmpeg"
  depends_on "jpeg-xl"
  depends_on "libheif"
  depends_on "webp"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/brzzdev/converto/releases/download/v0.2.0/converto-aarch64-unknown-linux-musl.tar.gz"
      sha256 "80d747258f1c0ee653a63df339ce7125112e508859364d8691ca477f3e1b0365"
    end
    on_intel do
      url "https://github.com/brzzdev/converto/releases/download/v0.2.0/converto-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53ce8ae63cc19064d55cc3714b07408fa1d35db4b857734e36c0a7fec8c5d5d1"
    end
  end

  def install
    bin.install "converto"
    bash_completion.install "completions/converto.bash" => "converto"
    fish_completion.install "completions/converto.fish"
    zsh_completion.install "completions/_converto"
  end

  test do
    assert_match "converto #{version}", shell_output("#{bin}/converto --version")
  end
end
