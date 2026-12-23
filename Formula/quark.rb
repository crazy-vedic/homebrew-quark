class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.65/quark-darwin-arm64.tar.gz"
      sha256 "82f802aa6ffd9a8b8610261ff0a3d4c8c4bcfcbc402b72f4d9b18bdd6605a4b7"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.65/quark-darwin-amd64.tar.gz"
      sha256 "c1cdc5245f8becfa987bcdd406ce06982b1ff41f97ee47db728541a2481b62b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.65/quark-linux-arm64.tar.gz"
      sha256 "e6cd82a388bbeb4accc7598dc56a92a3b1356c0ded13595f9434e71b66c3e8eb"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.65/quark-linux-amd64.tar.gz"
      sha256 "ddd94648a8bcc9469895b2e64aa053438743c8b18c6694d34af62523706d0c42"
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
