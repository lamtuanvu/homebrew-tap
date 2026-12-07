class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.21.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-darwin-arm64"
      sha256 "2ce8ab8dc73ab5ac1ef5957291cf0045b574b6d20993f47c568c01de7e04c103"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-core-darwin-arm64"
        sha256 "d16ae7a7f8ff12e576a4c8069f106f2470c278fcb0df4986e375f04d9f2b3e60"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-darwin-x64"
      sha256 "e82cff8afbc231af2630c8f419ae85fc53528142780bd58ae37df17f240b62d3"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-core-darwin-x64"
        sha256 "6e83bc75d53af16975d7762c1633c7dc1c918e0cc4bf9b4dbdee216955813f9f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-linux-arm64"
      sha256 "0d06fa76223cedb6d74608d97ba81c3849d4d75136c658f8a31c181a99b0129e"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-core-linux-arm64"
        sha256 "00f894e4acd49411b259607f25945628609a666d248de3cb320d79b8cfd7ee2f"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-linux-x64"
      sha256 "9cfbaa14b96d0de6123473d202fb73ff8f3e8a95462a38587a3fe344aabb72bc"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.4/pacer-core-linux-x64"
        sha256 "6381ab8daebfc09eff160814b5098c9cdd7b9129e64120618f6104a043bc0cdd"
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
