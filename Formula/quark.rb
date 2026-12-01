class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.41/quark-darwin-arm64.tar.gz"
      sha256 "03419d35178dd90a7c376b99111e653316a37ec145a5295ac7e68a1ad559c9b0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.41/quark-darwin-amd64.tar.gz"
      sha256 "ee701f1fd407f3f983476805c62e83c923d88a9a4bee5204a31c80aef530cf6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.41/quark-linux-arm64.tar.gz"
      sha256 "6546bec2379ecf7310cfbf8aea5597b60c216ebf119a0499e6cf662993472769"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.41/quark-linux-amd64.tar.gz"
      sha256 "defcbeb8e4ff8374f70ee4a4cc23b61b889089e091994e2d30623e1641e2995d"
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
