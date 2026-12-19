class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.55/quark-darwin-arm64.tar.gz"
      sha256 "bcfba90a2d7c702f4ad9bceee96174e23a138caf5bf2efcfa95eeb4812ba3a04"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.55/quark-darwin-amd64.tar.gz"
      sha256 "fada5cd7e21387a4c8021ed8b794f71f36124306e1dafeea819645de6802080b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.55/quark-linux-arm64.tar.gz"
      sha256 "258b3d9eb942e4027f99d2118693368ec0f84d63c138db712f5e1a968359bf48"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.55/quark-linux-amd64.tar.gz"
      sha256 "82d1f625003fd55d56d6a7804b0c2104523069f13a63b9848b133f38e0dc41ea"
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
