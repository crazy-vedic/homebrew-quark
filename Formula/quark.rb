class Quark < Formula
  desc "Fast and lightweight utility"
  homepage "https://github.com/crazy-vedic/Quark"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.54/quark-darwin-arm64.tar.gz"
      sha256 "63fa0bc17ac985212f8d7f43c75f7b16647031530342427204d4951829f38b6c"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.54/quark-darwin-amd64.tar.gz"
      sha256 "e1459e33b169da83f46f25b8443c8b0959254b3d112c93e08eb9563eb1da7e75"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.54/quark-linux-arm64.tar.gz"
      sha256 "6542d92ebbb62851bca122a94a557223174e3287e0c04fd688ba0ecfe47a6614"
    else
      url "https://github.com/crazy-vedic/Quark/releases/download/v1.4.54/quark-linux-amd64.tar.gz"
      sha256 "63e1c28c74c8ef67b141846658ef888e587274ae372d2e79d8986613906c422c"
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
