class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.30/quark-darwin-arm64.tar.gz"
      sha256 "397cc399a5cb92e8544c1fc3a98e1d1524bc494cc1b8fa680939981eddf36b81"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.30/quark-darwin-amd64.tar.gz"
      sha256 "945663df1c24da2b019a98bd986a8348c0c30dfb1b7482c7709dbd36d4ab8a8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.30/quark-linux-arm64.tar.gz"
      sha256 "f497b733490f5190862d0bfb09731a4ff6cd55ba3fa56f340bdfbd8be151953e"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.30/quark-linux-amd64.tar.gz"
      sha256 "a6eb276415557cf0c58870e80be62756bee763545d58cd84a8db8502245b6156"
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
