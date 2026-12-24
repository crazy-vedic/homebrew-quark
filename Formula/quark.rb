class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.78/quark-darwin-arm64.tar.gz"
      sha256 "016f3596952333381e24aa94239ccbcb1268f97ab3ec8b1040bbf500715f0fe5"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.78/quark-darwin-amd64.tar.gz"
      sha256 "086aa67385cda42fcfdaf6f5fba06750fbe639a6e2313079fae6f95130c4c4fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.78/quark-linux-arm64.tar.gz"
      sha256 "aa8e8d2a762bf14e4587c201b980af6d1f7d876ad051d3f0b2971ef0d22a3f19"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.78/quark-linux-amd64.tar.gz"
      sha256 "3bfdb8b2de9c3448519f6385d26373284d20061a353220cef28e3b6a116cff47"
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
