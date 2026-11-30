class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.33/quark-darwin-arm64.tar.gz"
      sha256 "0670377f9319641a08add1f01d3335fa42e41ee65d822a35c9c76ccce7a12918"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.33/quark-darwin-amd64.tar.gz"
      sha256 "44a91915945f5d6d55cb73702894f3d89dd5af957cd16947f7d9b00166797423"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.33/quark-linux-arm64.tar.gz"
      sha256 "0c3427383a318c6561f8ed764be994c53a346a52398b87cccaa60ea7065e4d66"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.33/quark-linux-amd64.tar.gz"
      sha256 "d5c30146b9bd8f3dad52d53fdcbbccc626f4490026bfe6ea0a9781ae7ef7dcc6"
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
