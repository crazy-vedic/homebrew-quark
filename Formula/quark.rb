class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.64/quark-darwin-arm64.tar.gz"
      sha256 "d3eafa76dd2453b878d5d0ef628a75f183b226fff25e61a3eb7553736126e4d0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.64/quark-darwin-amd64.tar.gz"
      sha256 "9699944ee883b893b6f0f579362d16b49ae90d439554e22bd066c60ee70cec3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.64/quark-linux-arm64.tar.gz"
      sha256 "4b694d40c185233b77f1e2bd349691811f3137e82e35ad78c50917b71d1064f0"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.64/quark-linux-amd64.tar.gz"
      sha256 "1ee3270b9e391a5d440570aafe20063ee32e3d5932b5aeeef483e1920c3f70c8"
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
