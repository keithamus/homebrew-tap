class Csskit < Formula
  desc "Refreshing CSS: formatter, minifier, linter and more"
  homepage "https://csskit.rs/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/csskit/csskit/releases/download/v0.0.42/csskit-darwin-arm64"
      sha256 "89b9e41d80fb876b49346de47b3c4879b52fc589adf64ff58cd853aa964ce2e4"
    end
    on_intel do
      url "https://github.com/csskit/csskit/releases/download/v0.0.42/csskit-darwin-x64"
      sha256 "2abf797d3618d865c312bbdae1403663cda0d7bc8f0ce2fd3476711774d0e125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/csskit/csskit/releases/download/v0.0.42/csskit-linux-arm64"
      sha256 "0fae1969e9f7ac40c44ec5713f34a4a340f273d1ec378c4f42465e101f171e0f"
    end
    on_intel do
      url "https://github.com/csskit/csskit/releases/download/v0.0.42/csskit-linux-x64"
      sha256 "6b4c94a69f980a59e893d56e3aa692ecdb30adc06b70d374e2a505ed3aef6207"
    end
  end

  def install
    bin.install Dir["csskit-*"].first => "csskit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/csskit --version")
  end
end
