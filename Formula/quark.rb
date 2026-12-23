class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.63/quark-darwin-arm64.tar.gz"
      sha256 "ba5c703ddd105f5530d5c3aba8bf58e3e7c51e1e00eae36ca396233d9113eada"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.63/quark-darwin-amd64.tar.gz"
      sha256 "c0028a07258c43e46dde9729c550d14e6043879c496d46db7d764084cd786a63"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.63/quark-linux-arm64.tar.gz"
      sha256 "8559b18b3e209538001208a7b2dad4eaf54ca1cd3cff337ebcb4a23e005d50bc"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.63/quark-linux-amd64.tar.gz"
      sha256 "dd4a0baf92fef0b442fce996fa54d92b3a696b6b975e1a1407cb0b8fcb466328"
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
