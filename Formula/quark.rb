class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.34/quark-darwin-arm64.tar.gz"
      sha256 "9b10a04ede7bfb62f13bcc629130daac0e3e9e6e7a91a990fe27bb32de6db9a1"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.34/quark-darwin-amd64.tar.gz"
      sha256 "d987191c7eb525f2d95dcf87e848805b0fabffc25e63ea75a31f73c5938eae2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.34/quark-linux-arm64.tar.gz"
      sha256 "5b2a42f11ed366d12dc4544e8ebbaac3c326d6a42e91f58915099607aa0d3be1"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.34/quark-linux-amd64.tar.gz"
      sha256 "7501e95f345d1c7e8aa4db2fd13e8cde07ac601f185e77dcbe08a93345c2e9ca"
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
