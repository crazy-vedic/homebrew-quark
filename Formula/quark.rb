class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.80/quark-darwin-arm64.tar.gz"
      sha256 "b5f73bfe28d9d58104934948378d0dd4d51c5d5cb4eff4c2ce9fad2bc42bd807"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.80/quark-darwin-amd64.tar.gz"
      sha256 "1e77011c88f2a5df7d1f7423f833f2fa00887fd8986ba38cab9f6d731d1f50f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.80/quark-linux-arm64.tar.gz"
      sha256 "b9975b766aaf146f582fd3d24be6246c0dbd87b8c106c0379a2d8d37fc31cee6"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.80/quark-linux-amd64.tar.gz"
      sha256 "438ffb7e29c96664ba4fbccd76f3076c9d9b2d52f9c6957755f53a4eb5f93c98"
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
