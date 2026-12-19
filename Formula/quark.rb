class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.59/quark-darwin-arm64.tar.gz"
      sha256 "70768f5841dccfd333bbd19db1da2ef8fa33adc2e6b457616db074ddbbf848ee"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.59/quark-darwin-amd64.tar.gz"
      sha256 "9743e85b815dc9a32caf4bc53297a945b7c452b0a66377d906f59242513b2819"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.59/quark-linux-arm64.tar.gz"
      sha256 "a07b5818b7d055d559ba99c03661fa922364bf6d16293f390ee785b6fd005a4c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.59/quark-linux-amd64.tar.gz"
      sha256 "c5223712ed9538a356f13916b31f433ea8b771db6334508445a89f9162d804e3"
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
