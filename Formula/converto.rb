class Converto < Formula
  desc "Shrink the images and videos in a folder"
  homepage "https://github.com/brzzdev/converto"
  url "https://github.com/brzzdev/converto/releases/download/v0.1.0/converto-aarch64-apple-darwin.tar.gz"
  sha256 "2dc37f2b116a1399bfa25890a2d9c61faffc0baa8f5503112449a271653b0b34"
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
      url "https://github.com/brzzdev/converto/releases/download/v0.1.0/converto-aarch64-unknown-linux-musl.tar.gz"
      sha256 "52ddf707f1eae10829fd61c6dc7b63cdf061e1166adf802fa63f34e1f3a545f8"
    end
    on_intel do
      url "https://github.com/brzzdev/converto/releases/download/v0.1.0/converto-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a70d83f527713d707660dffed29633dcb8932845f48828e5ee2b9df3ccd26b9b"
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
