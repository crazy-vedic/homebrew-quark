class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.76/quark-darwin-arm64.tar.gz"
      sha256 "dc549c63a757e7d03ece986b424742f319b2d3ba392dc322a379ad1da783775b"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.76/quark-darwin-amd64.tar.gz"
      sha256 "1657bbb9b6929cfb5fb7ab0d1e33dc878a1e02d8c2189669b78373705e318dff"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.76/quark-linux-arm64.tar.gz"
      sha256 "62edc26857e2aca282ca56b1d0da2a8ee72d98fa77506eb50c8d1ccfedcecf5f"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.76/quark-linux-amd64.tar.gz"
      sha256 "e0c9c965d3b557c57b29659e095d347c6da4eefecf3aac5d0f1b9bffdcc23091"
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
