class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.74/quark-darwin-arm64.tar.gz"
      sha256 "df04339fbb7264c9b85f852854298a64f8cc02c9e614f5724e2fe97354443060"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.74/quark-darwin-amd64.tar.gz"
      sha256 "76a061a0af4ffe619948c02bc1e846dedac6bb6e974f088164cfc5b08a8c979e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.74/quark-linux-arm64.tar.gz"
      sha256 "400c8636bd5360948b21857c2b8f264a2d3c335ff156e27abd3e284a4dc8ed01"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.74/quark-linux-amd64.tar.gz"
      sha256 "0fc2f698210967c38b8394f951c7b8720a93d90fadac1c83631a9aae738bcf91"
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
