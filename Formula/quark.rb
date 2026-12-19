class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.46/quark-darwin-arm64.tar.gz"
      sha256 "352376aa6e8ecebba7cca32c4ef1ca010b347134fae3ace4cbf75ef88a75f54b"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.46/quark-darwin-amd64.tar.gz"
      sha256 "dc79e91e4ca3d969f40668ee01f728a1b830c8e606210b282935810c11dfc44d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.46/quark-linux-arm64.tar.gz"
      sha256 "00d666aebc9c50a0c6f342107df4522aa03294d514c884fd23b46d3744d3d7c0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.46/quark-linux-amd64.tar.gz"
      sha256 "6c7ab60bef1a696944772e8c30416f0b2795326fdc1b3447f26eeaa2d81b7f37"
    end
  end

  def install
    bin.install "quark"
    bash_completion.install "completions/quark.bash" => "quark"
    zsh_completion.install "completions/_quark"
    fish_completion.install "completions/quark.fish"
  end

  test do
    system bin/"quark", "--version"
  end
end
