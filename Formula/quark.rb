class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.56/quark-darwin-arm64.tar.gz"
      sha256 "09c08d17a49e96af1719be8fc5114460706bb5159880391d26ec40ff2ad988a1"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.56/quark-darwin-amd64.tar.gz"
      sha256 "d488fed31f4ef9ceca1ce51af0d50ab7b16e96810de34076b53e7a1de4a8a90b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.56/quark-linux-arm64.tar.gz"
      sha256 "d0b7a411eba047d5fce4c473a933b153aaa17d7da77314ee9a61e2389a126189"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.56/quark-linux-amd64.tar.gz"
      sha256 "b9d4b94e8533ab5316a0f700b7ad30744d287f18ea0aaad509fd97b1877d60ac"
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
