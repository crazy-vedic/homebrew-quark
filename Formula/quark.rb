class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.66/quark-darwin-arm64.tar.gz"
      sha256 "8afc1878a51ca5bebaa48d82f76bc94a72b95340f916fc5c84fbb59c43d03252"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.66/quark-darwin-amd64.tar.gz"
      sha256 "abdd982a4876d1fc9ff936ad9218ed978203bf7b69d2d98d9386d8a288fb3154"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.66/quark-linux-arm64.tar.gz"
      sha256 "e6d4a2545e3bed9b16091434273faa49100215f8214f1b264ed547833c4400b3"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.66/quark-linux-amd64.tar.gz"
      sha256 "1313251a08317ea26082b71b277ab027a82985af0b8fd99706ef73691f636599"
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
