class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.44/quark-darwin-arm64.tar.gz"
      sha256 "58986a15d376f4d8c544cf86302730b7eea35fba2b3c100183ce23cc33329a30"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.44/quark-darwin-amd64.tar.gz"
      sha256 "b774ad005d7eb629ccba3abc22d64a26a3d8b9af7b883564cefbee49f44ca622"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.44/quark-linux-arm64.tar.gz"
      sha256 "10a3628fb285abcd7bbcb91fd1e32d545d99d48b1de11a52cd50e02cdbfbd3d4"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.44/quark-linux-amd64.tar.gz"
      sha256 "fa3f4f0c4a33184333388eec0606cffda19aeeb2173d98f416e280bd3603ccad"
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
