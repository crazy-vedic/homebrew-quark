class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.53/quark-darwin-arm64.tar.gz"
      sha256 "57965e15a79bc4693a3b5875f5b87d18fedb4b33ba5020667473b12565115d7d"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.53/quark-darwin-amd64.tar.gz"
      sha256 "305847e189e7d482fa61fb0cb5b23b1f731f285d86cf3e30f198c47d5ebe2587"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.53/quark-linux-arm64.tar.gz"
      sha256 "18ffa3939f583e275531eb98c8fcdf509486047bee383a0dea1aeb985c34b535"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.53/quark-linux-amd64.tar.gz"
      sha256 "07f5259bd4cff33bf415d29abeae9f752227996788da35d0545a1c70b410e9b3"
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
