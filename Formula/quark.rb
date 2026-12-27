class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.82/quark-darwin-arm64.tar.gz"
      sha256 "5b9683329aefbd29017815a011c65bdb078e654ce61a1c36b11c7d08f1e145fe"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.82/quark-darwin-amd64.tar.gz"
      sha256 "5604cafc3ad84f6df301a092476a8b735f351a36a6238ac126deea82c97486e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.82/quark-linux-arm64.tar.gz"
      sha256 "495e3056acc3dad5c71032937463c7caa177ac3cb7240d070904fb2dccef594c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.82/quark-linux-amd64.tar.gz"
      sha256 "507f781dc4f7a00cb05ce591e62d83a6d5286369dabcee403e672ec88b6c3bcb"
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
