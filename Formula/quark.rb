class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.31/quark-darwin-arm64.tar.gz"
      sha256 "bb98ce0e42764c6ea42aba5f50dd08f41e01de2642a8e8dc01e1a3b26911c6e1"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.31/quark-darwin-amd64.tar.gz"
      sha256 "66c70a4a35ef962dcba0422c299f78b85c8d3b34e743a120dd9ff9e2e990045b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.31/quark-linux-arm64.tar.gz"
      sha256 "d1b04688cfffe29fdfc7596fbb4f3149194abc62a88e336f0ff1f2ef3668de94"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.31/quark-linux-amd64.tar.gz"
      sha256 "08b5b5be200590c439ad85f39ec130020084e829e4bb271c3e5b284a66834487"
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
