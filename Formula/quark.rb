class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.37/quark-darwin-arm64.tar.gz"
      sha256 "296dd1a05711b20172485cae524eff866c555dcde5d7c8940f3195c0eb6c06a9"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.37/quark-darwin-amd64.tar.gz"
      sha256 "054b2f05804d6dd59aa3ce82e61b3d12cccae53755a739cf4dfa2507875528f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.37/quark-linux-arm64.tar.gz"
      sha256 "4dee1ed3c57e16f5daf1ccf0d76e7535fd8de889e4f7b929c925d965f8dc6d92"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.37/quark-linux-amd64.tar.gz"
      sha256 "b927a635bcad5be2b11357973c8eb6868e3e29f80a00a902e4c32e6552b2eccd"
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
