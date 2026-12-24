class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.75/quark-darwin-arm64.tar.gz"
      sha256 "422fd99301408793e0d6ded626a71d2ee4ce92263ea776b3c8b1b16572719677"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.75/quark-darwin-amd64.tar.gz"
      sha256 "950f3db78074c124e85e5fe024908beb17480811c9ba48e503985b1734b81bbe"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.75/quark-linux-arm64.tar.gz"
      sha256 "6d88da74e16d256eaf60febdde9b39097c653152fc5b5a76a3adc90a8a1c3660"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.75/quark-linux-amd64.tar.gz"
      sha256 "f6a76a319f77154285aa3db6cb1160982c488f5549b9d2b0ec04fbc3cf31fdee"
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
