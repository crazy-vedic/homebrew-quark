class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.68/quark-darwin-arm64.tar.gz"
      sha256 "b7f82a75b208b73cd3571655dac8c413a989fb8c829d655df22c90b78be65d3a"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.68/quark-darwin-amd64.tar.gz"
      sha256 "f650bf5eb29efecbc89d7c61162f42fa990a24e0990106ea59e35204ac8258d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.68/quark-linux-arm64.tar.gz"
      sha256 "fbdaa9b40087a9b7df8ba5b72e58435ba9bcea74a2a4cb6cb7cdb953aeb0c888"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.68/quark-linux-amd64.tar.gz"
      sha256 "5ee46a683e2e48a7a97573bbf4d35546b3003b24f509b46211c39bfa8c664832"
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
