class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.62/quark-darwin-arm64.tar.gz"
      sha256 "b4f134aaaeed7142b373bb499b48fdc9c92eef121a9cfe9bae653a1d7923e01f"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.62/quark-darwin-amd64.tar.gz"
      sha256 "c610120b48a29fd3af97c383b77d92c6edff79919f734ee22d64aeceb37d8b9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.62/quark-linux-arm64.tar.gz"
      sha256 "f80e7000e98f80d9274a104066c059269260058f6ccc9a6de62ced41f54d9b76"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.62/quark-linux-amd64.tar.gz"
      sha256 "bf64399b3d42c94adbba1c76afd0c278a20e076e57850ef757bff483b767d3fa"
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
