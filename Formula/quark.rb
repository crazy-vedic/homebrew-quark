class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.57/quark-darwin-arm64.tar.gz"
      sha256 "feca8e0617c1f66c676fabd77dddd2df1d8171da560f87240efcfe9a28c696ef"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.57/quark-darwin-amd64.tar.gz"
      sha256 "bd7a4bf06cad3c843db8c87a1b1464327cc2c8804cbdffd98228e769b2dedb7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.57/quark-linux-arm64.tar.gz"
      sha256 "8f661f671e1f81db322dde97a4b27df20218d5ea602f7e83434f4bbc843c465c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.57/quark-linux-amd64.tar.gz"
      sha256 "86ae6675168d503d2927807b0c0d4d82c3a26d158cbf408388898e21c49a5c69"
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
