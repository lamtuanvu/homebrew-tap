class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.20.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-darwin-arm64"
      sha256 "0bb4eb10a5eca7c88bc6a72d9d75b57ff0a5dcc4104b71faa31d00e45f90f8ab"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-core-darwin-arm64"
        sha256 "e0105986657c0ba3b1a32fe41415f2b22884f90785d7cf2ca5b599cc729a26dc"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-darwin-x64"
      sha256 "2388a33fec2372da4cae71dd74c2d6f941eae2c0e405558cdc665ae60b526d34"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-core-darwin-x64"
        sha256 "9f5d57699f130cbe34b46de95cb018e10513f9a6b432e93c1580323c7767276b"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-linux-arm64"
      sha256 "e13f19eb4659c3f71f32d6ab222b492d259d5a86ae1adfd99c4af7c2ef0cd75f"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-core-linux-arm64"
        sha256 "32e8da400a835a602bca35afd9bdc5977c9d26c9d8e043bdf3c06f12013b8452"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-linux-x64"
      sha256 "87b41f7de61fa283887687ca1a5be13ca25b9dc4f07df21c574b97d04e6b8d4d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.3/pacer-core-linux-x64"
        sha256 "2e95457177497361fe91adb295b7911cdaec7ce4abc16c3afbaeb6eda2c7524a"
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
