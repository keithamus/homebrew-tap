class Csskit < Formula
  desc "Refreshing CSS: formatter, minifier, linter and more"
  homepage "https://csskit.rs/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/csskit/csskit/releases/download/v0.0.44/csskit-darwin-arm64"
      sha256 "2e03de6805436a387c5361907af5870817e3877b018828dd5ce9f443b78da5ad"
    end
    on_intel do
      url "https://github.com/csskit/csskit/releases/download/v0.0.44/csskit-darwin-x64"
      sha256 "dcc1dc65d3e7fc1ed4d0882a09a00db59d193f6ec498b3ab2ca7e0d3e145c661"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/csskit/csskit/releases/download/v0.0.44/csskit-linux-arm64"
      sha256 "d8ddf1c1afb702eeb007008acbb0c0322250121fc7b020afc641086c78da8cda"
    end
    on_intel do
      url "https://github.com/csskit/csskit/releases/download/v0.0.44/csskit-linux-x64"
      sha256 "dec40fbf2908f759f7b873babee441de09b09ae62ae25f23b02093ff1cfb3ba2"
    end
  end

  def install
    bin.install Dir["csskit-*"].first => "csskit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/csskit --version")
  end
end
