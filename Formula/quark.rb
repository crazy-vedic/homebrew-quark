class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.50/quark-darwin-arm64.tar.gz"
      sha256 "c06e4b2de5e1f126d411faf427d02e3a9449a25056ecedb81081cbddfc69fb1a"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.50/quark-darwin-amd64.tar.gz"
      sha256 "ba758750a2624abef5cba9845f551b08c995ca18cfcd9993aab925dccb8967e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.50/quark-linux-arm64.tar.gz"
      sha256 "9ca54579035655af8ae320257d90f34ccd4cea7563eb3a23f6e5d0f8317e4d45"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.50/quark-linux-amd64.tar.gz"
      sha256 "ab59409670e95f12f415224c23dee0765316e1a1aeca5cb16242da756de992a0"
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
