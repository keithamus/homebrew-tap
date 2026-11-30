class Csskit < Formula
  desc "Refreshing CSS: formatter, minifier, linter and more"
  homepage "https://csskit.rs/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/csskit/csskit/releases/download/v0.0.43/csskit-darwin-arm64"
      sha256 "f8f5372cc9d1460c76642ea1f3e51fabf1729b1ea1b0ef01ec60a903bfc1ab34"
    end
    on_intel do
      url "https://github.com/csskit/csskit/releases/download/v0.0.43/csskit-darwin-x64"
      sha256 "afbf7edbd93f966e29b8ba8257bfa5dd28db953ed74a5c76100a9c8829733d10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/csskit/csskit/releases/download/v0.0.43/csskit-linux-arm64"
      sha256 "7dc6d42d265988fbf6a0cb99f3c95901cc51ba363d1a6ce89c15a3ef337b2fcb"
    end
    on_intel do
      url "https://github.com/csskit/csskit/releases/download/v0.0.43/csskit-linux-x64"
      sha256 "2897dd361a0b47e7dd7451c9d67678f42348daee3f1c40ab3f79a7b8c5d46ab6"
    end
  end

  def install
    bin.install Dir["csskit-*"].first => "csskit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/csskit --version")
  end
end
