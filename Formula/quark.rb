class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.45/quark-darwin-arm64.tar.gz"
      sha256 "032911a88d8d3ee6f3ae6c80f39cca1f5471e8820e8bd97863e2913e41a160c4"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.45/quark-darwin-amd64.tar.gz"
      sha256 "d8a59d637f72ba674d5756f4deb78038896b5e19684c6cd68761217baf985a60"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.45/quark-linux-arm64.tar.gz"
      sha256 "6ccc82d92c9a52fe18c8ef4ed1e7b1ab8cc94b72523f989b6c97cf40ca03ad73"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.45/quark-linux-amd64.tar.gz"
      sha256 "3d638dfbe4a6fa5dfe427df57034ba46bed663ae0cbecd1b10cb09ef33957517"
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
