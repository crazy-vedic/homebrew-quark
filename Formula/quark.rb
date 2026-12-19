class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.52/quark-darwin-arm64.tar.gz"
      sha256 "ef7bedbf839842202b67728a5ac3688dd837314efe8429f599ea92fe47cd7877"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.52/quark-darwin-amd64.tar.gz"
      sha256 "9a056331ff4545a641619d7cc5adf787362df6caadacfff7451fd93ee04a4a47"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.52/quark-linux-arm64.tar.gz"
      sha256 "92b3160febc18fd71bc260f06e00ef14b372c60e6a9cd40ff91cc5fe86158835"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.52/quark-linux-amd64.tar.gz"
      sha256 "42d1890215aa6456c3c8f6ef41e06596f53cc614f89cca37665b4d1234640364"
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
