class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.43/quark-darwin-arm64.tar.gz"
      sha256 "4ab9bfd6c61b074dad5a2ba3db7e1f4ef286bede8cff631b8137e8f37261476b"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.43/quark-darwin-amd64.tar.gz"
      sha256 "c95d24b9fb13004989ccbb1c808655d14b5cd09594abd5e95b23338674370b30"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.43/quark-linux-arm64.tar.gz"
      sha256 "36dbd2ca5952b2c27500e34c2f25a98e953b3d418b518de29f70ed305ffc49df"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.43/quark-linux-amd64.tar.gz"
      sha256 "82bc27df95966aa54808cd2eb87d6277eb1031a51af7af923659f4c07acedaa0"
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
