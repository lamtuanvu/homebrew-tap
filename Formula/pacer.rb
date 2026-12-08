class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.22.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-darwin-arm64"
      sha256 "3e2068db196660bed96602a10e5547ac9cddbabf162ca529f432b5b077c2df13"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-core-darwin-arm64"
        sha256 "e17a74cc088ccd3ca3ad947c88ccebc7a3c231c85ac82027234417c6ebbeecf2"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-darwin-x64"
      sha256 "b55f2074a6cf585ddc7ba3c3f914fce84a404a5e1ea549c5ceee04a709fb1549"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-core-darwin-x64"
        sha256 "7730e41f6b4ebcb46c506daabfec52cafe2069be41302b35b8fb62d123c93d57"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-linux-arm64"
      sha256 "1fbf65fff116b4310244feaef50a537b47620614b92b6c970b0e9b12bbfcce93"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-core-linux-arm64"
        sha256 "f7473b82916ac840618df8dfd8fe913819e1e6da37fae709a3d3054e2e3fb557"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-linux-x64"
      sha256 "b2c23125f9c50dba8f9ed9f66f6a77abafbbad44424f8dadb36cb1daa4a78778"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.1/pacer-core-linux-x64"
        sha256 "e7df5e090d8126745ed0bee79ce331971c97d3e6867bb2d91ffd48dbd6cfac91"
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
