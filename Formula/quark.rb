class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.47/quark-darwin-arm64.tar.gz"
      sha256 "084a9de640e99d7e6335fe5b0ca38b19efa4c213fa15178695fdc00cec13a7b0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.47/quark-darwin-amd64.tar.gz"
      sha256 "8012c41c54bce9288d87872d18cf3b356ce5563de25a0dc4aa76db6a743b573a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.47/quark-linux-arm64.tar.gz"
      sha256 "41d40bb3913361d16c2233034d400f1064ce6ab510280da88c447f3a616b125b"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.47/quark-linux-amd64.tar.gz"
      sha256 "98d3e9cd546fac4c6d509306663e73c772c78e9c9fc348773f9264d626403a57"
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
