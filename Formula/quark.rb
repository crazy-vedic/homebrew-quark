class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.39/quark-darwin-arm64.tar.gz"
      sha256 "9014e6ffaa931e1923fb7c40b07fd9f78c951f6e8efc46062e3e4cf01448adb0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.39/quark-darwin-amd64.tar.gz"
      sha256 "ab9c3d1c66eba7cb051dd0634b9712192c16bbc68a3ab249502390e9f166575f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.39/quark-linux-arm64.tar.gz"
      sha256 "cd14ce8db4153495a678836fa020ecc0a710f0c6a5d44bae41ab69ef65be73c2"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.39/quark-linux-amd64.tar.gz"
      sha256 "ebb851e66421d5774de79e8867ce92fa6c0191945536c7c2f7b7a2f7c4a44330"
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
