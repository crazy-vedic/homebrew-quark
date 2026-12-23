class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.69/quark-darwin-arm64.tar.gz"
      sha256 "c0a0afaeeb608e02924eca875356b2e6b808e546ee4747bf11f0dd0cdeeffb2c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.69/quark-darwin-amd64.tar.gz"
      sha256 "0c8496f689f418f5f1ba0311bc3578b0427897911b3596e9a527b6cbb4e6de2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.69/quark-linux-arm64.tar.gz"
      sha256 "b27f95974ce0957157157e0b594a9a3bff35aedb546741e2cba314947728bbcb"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.69/quark-linux-amd64.tar.gz"
      sha256 "394d6f09e3913b6d1c6d4d6c026c816dd5c8e57e31c125a88460d3062149b7d6"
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
