class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.26.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-darwin-arm64"
      sha256 "39af8fb0a1102412eecfe72cba7cec0bcd118e44dd0954d95f7c53ecff45b7d4"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-core-darwin-arm64"
        sha256 "de329f4afef0293a4ae48a053edf0b0e9e1e0e4d5ea4e4a72511acf68ed370b6"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-darwin-x64"
      sha256 "56f980dd7e05ebf4be19db68615ff35750638d7d3656297adbb78d9c59ad6218"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-core-darwin-x64"
        sha256 "dfafdea7cbb8b618540a2f80929a1961705522916d98491f874087d0cb499734"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-linux-arm64"
      sha256 "aa4c6e9ea8e3f689c337787036272e23a2744eb4ae953ffffd7926d1aa2c2ae7"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-core-linux-arm64"
        sha256 "f86a2cf5fc056495051c65eb079d7a4931cc607de30fe3253ed511c3022b42dd"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-linux-x64"
      sha256 "8b4bf150b41d5ff0c3345a7a575234d25c63491425a60370dae8822c115c92a1"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.1/pacer-core-linux-x64"
        sha256 "77045bab6910bdadcfefd423c6c46167681258127bf97c99bd8a90f9f49f73f8"
      end
    end
  end

  def install
    # Formulae cannot declare a cask conflict; the desktop app owns `pacer` when installed (ADR 0021).
    if (HOMEBREW_PREFIX/"Caskroom/pacer").exist?
      odie "The pacer desktop app is installed with Homebrew and manages its own pacer command. Run: brew uninstall --cask pacer"
    end
    libexec.install Dir["pacer-*"].first => "pacer"
    resource("pacer-core").stage do
      libexec.install Dir["pacer-core-*"].first => "pacer-core"
    end
    bin.install_symlink libexec/"pacer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pacer --version")
  end
end
