class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.36/quark-darwin-arm64.tar.gz"
      sha256 "c08f103eaa1f6b882d8296aa886b31946b17db8e2994fc02a66cf2e0ad492757"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.36/quark-darwin-amd64.tar.gz"
      sha256 "894b1b742bf7d6501c7da32abc3d8720400bb8b8a153de43d7bf64c7f015bebe"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.36/quark-linux-arm64.tar.gz"
      sha256 "f4a4920e9333e72785e6b5edf09d3827b3183a78fb70cf7e30027e3ad10f3fb4"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.36/quark-linux-amd64.tar.gz"
      sha256 "7f5f6973ed4f7d6c283f30423e61722f287e97183c4f8287e480166c37035059"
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
