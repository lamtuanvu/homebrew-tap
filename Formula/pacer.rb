class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.22.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-darwin-arm64"
      sha256 "256d7ac7e56ea6a4759238e220b3d2e756a87c421bfd66d366c6c4c564d57208"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-core-darwin-arm64"
        sha256 "94c69a3b3894e3c700de748964755040379f7c9cf381803a2665e47926b36698"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-darwin-x64"
      sha256 "5af8e58eeaada781abceea83a6c8dd23135c0a71b5c562e32574680a35b96a52"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-core-darwin-x64"
        sha256 "5d9cd5ef29b0fccf118d7aaa60bc783e51384b26cf24a3b9cc9a14668696ea3e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-linux-arm64"
      sha256 "a42921eda6375dc6fdc2640623efe719181eb96ff114ff9a69ab68c5da07825a"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-core-linux-arm64"
        sha256 "8447552f0914c6d6d392c39e15545b6b1bae2c471d79d1fc21e48480ae4190d7"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-linux-x64"
      sha256 "ab1e25b3b8b6461db42e97a6e7fa86f1a7dc27991c4d0246a6a8d941ded7795d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.2/pacer-core-linux-x64"
        sha256 "fe6c3309343d05f57fcce0ad9acb47c0359cd984671cca518925f2fc17113cf2"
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
