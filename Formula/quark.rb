class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.40/quark-darwin-arm64.tar.gz"
      sha256 "124d3de3bc424dfaac93f1254d5e9c3c7d52f429d05925334ff5f987656f3f97"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.40/quark-darwin-amd64.tar.gz"
      sha256 "492971d6fc8685b3e46950c9691cba13c1f99b0f1b573d56afe89b4f459e4e0f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.40/quark-linux-arm64.tar.gz"
      sha256 "bec3bfa24ff25be458c4c730c01c5dcd4609e3e2cfac3a2753b7ab22c2671ae0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.40/quark-linux-amd64.tar.gz"
      sha256 "fa0aacd8d2b3427598cc993f8514531132ee0042b295fd33d17b1774e15ae3ed"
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
