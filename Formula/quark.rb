class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.71/quark-darwin-arm64.tar.gz"
      sha256 "b73b7ac7f28a07d84e42aa5957163b177d8947cc18d676b2128fc2e0fff14109"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.71/quark-darwin-amd64.tar.gz"
      sha256 "aa98943f5e6b54820f8fb2cbcdfbacd9045721b6d6cdebc3679fe3373cb41ea1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.71/quark-linux-arm64.tar.gz"
      sha256 "ca5b2ce5a9b2301774903f36d21126681be2dfe36d13aeb9274c9b023b743557"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.71/quark-linux-amd64.tar.gz"
      sha256 "581ce039a95f2f53c63ffcf7bf9d163ca3b69c54ce5714690f014b105da9b0cb"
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
