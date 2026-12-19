class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.48/quark-darwin-arm64.tar.gz"
      sha256 "3cef590b1836cecb98fd8f3be2a021f61a6076af105b6de4f42e4a2faf869a0f"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.48/quark-darwin-amd64.tar.gz"
      sha256 "ac078b1adba9a5e8f8a0d511eb51ef3dc99dd97b44aad104b7ea094be34405e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.48/quark-linux-arm64.tar.gz"
      sha256 "12cb8782c1d1dfe9dbfa977ce3be667046f4dca709d6b027b1bf1cde4bd11975"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.48/quark-linux-amd64.tar.gz"
      sha256 "253e277e38fc2218ef1c2bb0e43e7798c8e6f365c484fb3d0c1869eb390935f8"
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
