class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.49/quark-darwin-arm64.tar.gz"
      sha256 "ee3c4294e73ae47f7e54ecd20493939cf7f50383a2425063208a799373053c02"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.49/quark-darwin-amd64.tar.gz"
      sha256 "a447e8ae8a5f8156ed47671e8514e25c875a8fddea435d427acba0d98b125932"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.49/quark-linux-arm64.tar.gz"
      sha256 "44fa8dfb280a6ef7e71e9e1c00df957e1faaae15be947dc064ce46927ad4b254"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.49/quark-linux-amd64.tar.gz"
      sha256 "bb25156335df50d6665003f2478dd38dc5443d999629a7c3ff4ad1c63bcaecbe"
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
