class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.70/quark-darwin-arm64.tar.gz"
      sha256 "c5708d0ffcaae758ad8c606a72c044469006bbf149eede73159d4ed119b119ca"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.70/quark-darwin-amd64.tar.gz"
      sha256 "4cb8578118ad2679028f6f4823ff6d35a9a099e173a079a390c23203d9a2e50a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.70/quark-linux-arm64.tar.gz"
      sha256 "59bbc228158731e281123977c25c14b5ce680e3e1d3fc3b0e322e2e748705a84"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.70/quark-linux-amd64.tar.gz"
      sha256 "832e6e5e8562a6dc9663f41c140558a8ee960a9af9a9979d81c0954be7b128fa"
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
