class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.35/quark-darwin-arm64.tar.gz"
      sha256 "37e6c638fe67e2dc0a00492a1e88eb00eefe028712481cf7a205a370f7112f60"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.35/quark-darwin-amd64.tar.gz"
      sha256 "e2abbb17d6f380a5bb643fd7317b2fb78a385e8938d4365be43dbdeb70782530"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.35/quark-linux-arm64.tar.gz"
      sha256 "9659a65e1e9d0f538e3fc83da9b2ce43a4753610c368dd8e4286e207191d0ed5"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.35/quark-linux-amd64.tar.gz"
      sha256 "a2d21e37dc13ec500825f6badf0bacea98a2e9d18c8ad7e7afefdd60869aa4bd"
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
