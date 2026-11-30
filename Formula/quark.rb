class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.32/quark-darwin-arm64.tar.gz"
      sha256 "1f750e9d31e13897f0670d342de6e31900a4222ef6900bac38a3093ba8da3aab"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.32/quark-darwin-amd64.tar.gz"
      sha256 "5f52447c7a1f8af3324ed5c14bc4346056c5730745985d1d5f1e0f8ca2c28a17"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.32/quark-linux-arm64.tar.gz"
      sha256 "7e9819a7a4bd079c9497ed19dc4e44664297e30e267966d724604c003d68c92a"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.32/quark-linux-amd64.tar.gz"
      sha256 "6ec86ed16a1b49eb913a070e7848423d71d23f4da2d2275e7d1dfc879cdf6f76"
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
