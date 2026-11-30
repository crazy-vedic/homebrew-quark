class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.38/quark-darwin-arm64.tar.gz"
      sha256 "05ec9de680239f71eeeb79380432d6fe42b2e4397ebe0576fc3951917a7416be"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.38/quark-darwin-amd64.tar.gz"
      sha256 "71c39bd3475d4dfaff14bf3ea7ab8ce597fc6a05a943445d805517c0360b8fa9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.38/quark-linux-arm64.tar.gz"
      sha256 "dffec4852105dd6059d3ca3e587d6fa8ec25e7f1b3f6e83c63ba57f393293f5c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.38/quark-linux-amd64.tar.gz"
      sha256 "0b6edde9a0c238abbab93c6032801b9f85916e84204212c3f6dd9b2050f3ca5e"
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
