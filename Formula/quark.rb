class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.81/quark-darwin-arm64.tar.gz"
      sha256 "49b9c529f2af71774bc76a3e31247a60f3f8ca8448368f77ecb2ed29d5377d81"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.81/quark-darwin-amd64.tar.gz"
      sha256 "2becd62fc3f1d004884309fd96c5aee60c81994c41a39d75688f71eabbe7e3fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.81/quark-linux-arm64.tar.gz"
      sha256 "1d1f332f8c50686c925ad0e3f61500a69ac9b076926affcae79ecb5b085246f2"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.81/quark-linux-amd64.tar.gz"
      sha256 "1a31872808e0715f998abe2120dbec6b5222ac2c7a4892909499db1e1f8dd77c"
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
