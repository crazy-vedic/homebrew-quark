class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.60/quark-darwin-arm64.tar.gz"
      sha256 "862e391b365b3b2b4a200db19df3f00dcb9fdca39df4c87b7e47c4c9e8922842"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.60/quark-darwin-amd64.tar.gz"
      sha256 "f576e9ee9de6e8fb86d5cd846700ee0be6dbaca94f90c41c5a5bbd30363ca8bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.60/quark-linux-arm64.tar.gz"
      sha256 "e463e6e155e5ea3262ba3f713341fbdd512bb7a76258b87e2c40e8e9be154298"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.60/quark-linux-amd64.tar.gz"
      sha256 "55587e41bcdfee7c1324056b6f1a84fb1946fbe63874c45012751af72f141206"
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
