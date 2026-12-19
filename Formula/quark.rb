class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.51/quark-darwin-arm64.tar.gz"
      sha256 "eb92fa65a07da0e1e67afd68a7d6315ebd722200fbaf81f7fbb7249cd52ebc3f"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.51/quark-darwin-amd64.tar.gz"
      sha256 "af0ce785ea8ea11fcdffcddb064bc34c3944ca76478675c57470959a04c364c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.51/quark-linux-arm64.tar.gz"
      sha256 "986df34903033bc8d8874a45644faccec543718b3ceadd12f12e188c7f23cbe8"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.51/quark-linux-amd64.tar.gz"
      sha256 "b6c7c2b6846b288f25bec550d1e0c473adf1cba8356877df0745f6909d598ad2"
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
