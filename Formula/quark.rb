class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.72/quark-darwin-arm64.tar.gz"
      sha256 "2a99a924adffd5878487c46752eed7dadc994696be6033337081dd3311732003"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.72/quark-darwin-amd64.tar.gz"
      sha256 "47d5b502e2f08d7ff40469b5078d0899bd0503afefafa7abd0febf5302d9945b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.72/quark-linux-arm64.tar.gz"
      sha256 "31f51a554fdd6bd09184624b34906c49d44bb1e1b0813131834e858305af9fcd"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.72/quark-linux-amd64.tar.gz"
      sha256 "df59b6b503db26ac49c420c6572f9ed27b560676b84374fed7b7378a840cd3f6"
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
