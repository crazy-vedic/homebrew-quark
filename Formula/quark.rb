class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.58/quark-darwin-arm64.tar.gz"
      sha256 "68ab1969f36fe23872450e467022ba9c60411fbbf712963ec43b7bfa7b855184"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.58/quark-darwin-amd64.tar.gz"
      sha256 "54cd7cbff05204a8c4be66a68f1e922f229c4157967516cb0a2391b3cbae34a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.58/quark-linux-arm64.tar.gz"
      sha256 "96ca46d67608151bdaf63020840be5e86acf69c9a4c85650c793b1d30c75cd5c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.58/quark-linux-amd64.tar.gz"
      sha256 "4247d641ca5a47fe6187823a1756c50791243ef3e65409abc63cef2b567126a2"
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
