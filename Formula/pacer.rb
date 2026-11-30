class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.20.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-darwin-arm64"
      sha256 "b7be93817f137d63fe70bdbcbb078d88320f6b51d898501ba522dad496bb49f6"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-core-darwin-arm64"
        sha256 "e7dab3055099eb0f280d1526c178c7290b75cd3cc645ce6f4ce184c5330f845d"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-darwin-x64"
      sha256 "ee6d79de905c9db1a0e419c9ab0a6673333574a91ebd6ecf0bb76e2dd34c9452"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-core-darwin-x64"
        sha256 "46bd8c89e904f7bfbf1131d75940b10d17008b5e594427f476571c45640b2f6e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-linux-arm64"
      sha256 "d8f3bfc8ab2634a8cc35f50824995457be03b78c2d87f1b0fe7b7342d749368a"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-core-linux-arm64"
        sha256 "debdb802c37011e2ca90e14e8baa6d15077c13fa27ddb069994b72c9bd184c27"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-linux-x64"
      sha256 "0adecabd316e6c2c7b4b01c82865dc74bffe8a408c69927aeeef254918c10bc7"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.1/pacer-core-linux-x64"
        sha256 "36c3b0ef02dd4d6fb427004ba07bc4b03950405440360393ed343c015cc7e4db"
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
