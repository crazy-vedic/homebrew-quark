class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.79/quark-darwin-arm64.tar.gz"
      sha256 "5d7d7178de0a332c596ad6c579341aef127178cf03be1c49b59b837c765f9832"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.79/quark-darwin-amd64.tar.gz"
      sha256 "2fcf30642d635b91b848068cb2673129c4a82f9425c52efe2fef589af0efdebd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.79/quark-linux-arm64.tar.gz"
      sha256 "b0f7f3b8926685fda998f8fe1b47689196e33737059a8c7f3953d67e7bbee334"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.79/quark-linux-amd64.tar.gz"
      sha256 "e14b7af265bc3f2e263caf9289481139d6d4f20d790049a04efe944c322d2f65"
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
