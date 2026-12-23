class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.61/quark-darwin-arm64.tar.gz"
      sha256 "4d525b2345e01dc5ea2887b521733233f5d54946fc22d00abe16dfb9f2d62042"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.61/quark-darwin-amd64.tar.gz"
      sha256 "abf85eba7b2838713ea16c272d59ba263f3d327da8df54ee4b9dc5e6d752106c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.61/quark-linux-arm64.tar.gz"
      sha256 "e7a2763461902540eb145fe311025d2795d9f351372e5fcb6e96595b43b6774a"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.61/quark-linux-amd64.tar.gz"
      sha256 "6f221dbb9309a89d634002ce7a5508fce086f5fb9801414283c94642e6f5edf0"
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
