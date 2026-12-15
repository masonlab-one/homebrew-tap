class DesignTokens < Formula
  desc "Generate CSS, Tailwind, Bootstrap, MUI, Chakra, PrimeNG, Fluent, MudBlazor and other themes and code from W3C design tokens."
  homepage "https://github.com/masonlab-one/design-tokens"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/masonlab-one/design-tokens/releases/download/v0.1.1/design-tokens-0.1.1-osx-arm64.tar.gz"
      sha256 "8652bc808b9d79fcbf95920b05de3aeb40288cc4748af67057c85943df5710e2"
    end
    on_intel do
      url "https://github.com/masonlab-one/design-tokens/releases/download/v0.1.1/design-tokens-0.1.1-osx-x64.tar.gz"
      sha256 "f62cf792d5ae2cbfccb5d48a8eeb6cbc078e9201afc83a2855ea1fa0e23b6456"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masonlab-one/design-tokens/releases/download/v0.1.1/design-tokens-0.1.1-linux-arm64.tar.gz"
      sha256 "efd6dbe60a9b65e83099035d1f1f15f467e7f78d41b09d44ba27e44456539c27"
    end
    on_intel do
      url "https://github.com/masonlab-one/design-tokens/releases/download/v0.1.1/design-tokens-0.1.1-linux-x64.tar.gz"
      sha256 "215d65826a5722dd9416241eba4daae91a6684ef95249c2274376560028759f7"
    end
  end

  def install
    bin.install "design-tokens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/design-tokens --version")
  end
end
