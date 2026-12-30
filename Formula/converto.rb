class Converto < Formula
  desc "Shrink the images and videos in a folder"
  homepage "https://github.com/brzzdev/converto"
  url "https://github.com/brzzdev/converto/releases/download/v0.1.1/converto-aarch64-apple-darwin.tar.gz"
  sha256 "1c58030a1737a7904a4ceb5d47d6dfa2e53b14506640c15ddb1a341187f37575"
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
      url "https://github.com/brzzdev/converto/releases/download/v0.1.1/converto-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1af7eb0566969627fe11e4b19d41563594afb92592d4220066ec95e7f79c2701"
    end
    on_intel do
      url "https://github.com/brzzdev/converto/releases/download/v0.1.1/converto-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b29bb474c4da773d2b590a16f09943c3f16c85c7578ce9bf679bbf3e48baf7a"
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
