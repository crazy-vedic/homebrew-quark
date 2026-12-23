class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.73/quark-darwin-arm64.tar.gz"
      sha256 "5de8256e3180a0e87f5c7c88b6cf218cc473a8fff0da922f5c87c72eab3ef510"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.73/quark-darwin-amd64.tar.gz"
      sha256 "d08ed5ca0cfcbb5e09eafa2eaaad78f6994b1c16d932d5ff6b61a578192b6af7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.73/quark-linux-arm64.tar.gz"
      sha256 "745309eb5065840483a5fc5d565f91b4238e5202949bc08147d9bf2d6ad78e7a"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.73/quark-linux-amd64.tar.gz"
      sha256 "945d16407b5b4ada69f360f40f13ccfb08a5116e8e08e2a3e20e62a1d49b9533"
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
