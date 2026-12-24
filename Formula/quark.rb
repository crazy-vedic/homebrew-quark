class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.77/quark-darwin-arm64.tar.gz"
      sha256 "c4512910325493b338a6cef4c57dfff2e08f5efad5458718a55c078e8209a5a9"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.77/quark-darwin-amd64.tar.gz"
      sha256 "ecead25f5bacbb52912abb9e21b1337a99a7864f45f568ab925b447828e8b862"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.77/quark-linux-arm64.tar.gz"
      sha256 "59f17e11f0a077e0072a1838368b801b73735d15f1110a62ae192d1519289eb7"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.77/quark-linux-amd64.tar.gz"
      sha256 "9b391dd3f17f8e146bde26cf18120d9510822d7c28c1f772c36c895315bbd2fc"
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
