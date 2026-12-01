class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.42/quark-darwin-arm64.tar.gz"
      sha256 "a85a3bedddb79388b06676863edc10d3bda88932737ea427956607c69db7192d"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.42/quark-darwin-amd64.tar.gz"
      sha256 "4182d20536e7a887a3ef380080bcf56fc361a7532f10c62c4df21047abcec8da"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.42/quark-linux-arm64.tar.gz"
      sha256 "7482f62e0d30af36db4cf79a0fca759c5c48d6fb2d3ce101bce9da7c228a5ca2"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.42/quark-linux-amd64.tar.gz"
      sha256 "c74eeb6f22ba49863c67d7a62fe60e6b56eb4f36b6a9699891900e05f6455bff"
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
