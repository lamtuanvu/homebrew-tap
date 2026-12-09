class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.23.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-darwin-arm64"
      sha256 "7f72fde9cb27e528ab871e27d14ebeb7a59c4433f1f3f7701dd359a0bab8e5f3"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-core-darwin-arm64"
        sha256 "4784c5ad85171d15c7ad412bf9d8bbe3abd28c8f722ffdeaeb221d78867e5410"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-darwin-x64"
      sha256 "81ba9b6c18ac0789ffa02effc33bbb5a0e0c8a755696affb5a865ee4065d2eb6"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-core-darwin-x64"
        sha256 "222f1a61594534ca3b45cb8dc5ec323ac8a56e25f60abf9e6ebc4be0a9b309f1"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-linux-arm64"
      sha256 "82e3b8b4950726617ee680537405f9bafe710ee4a45f0bdd64be0e1e895912ea"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-core-linux-arm64"
        sha256 "9e290951c9b13d16894700b285f898d8fe45f4dc2197ab751f8c6b127d340250"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-linux-x64"
      sha256 "17249da0fafe3dc7553634a8637405a20216ade0d6394fe26ffc4acb92168cdf"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.23.0/pacer-core-linux-x64"
        sha256 "4bd275dd2d6fe08415d2944b6ca078056e287f31c1fd08b1c60c16bcea598e3c"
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
