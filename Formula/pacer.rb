class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.24.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-darwin-arm64"
      sha256 "bef3d172cbffc9882c87ddf39ba9ef44f16bfa69521d11df4fba6c82ebb00bb5"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-core-darwin-arm64"
        sha256 "1861bb03e286cd39f86509d1c944b447386911b40f0ec414c5c205234447b811"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-darwin-x64"
      sha256 "3c8d32d0930129ed351d49b7b936779165fd89eac1b8e272d5e969ff58effbac"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-core-darwin-x64"
        sha256 "cbc482b1dabd9ab3cac5316c85f2ce3e6e486590b961deb685092c5e01a6ba15"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-linux-arm64"
      sha256 "6001fdab397584b59f0528b5ab9b3a1ef2ecc1d061490c81f86a1faded2550d8"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-core-linux-arm64"
        sha256 "fee7f11090d7d1d1efbc26ab057360eb440f88d6a56904757f13b58c68dd583a"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-linux-x64"
      sha256 "d4e7ec000792a3cc7ba54005f6a1b7f11b456de63bd549128391e2d00d840f42"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.24.0/pacer-core-linux-x64"
        sha256 "5383fd2d5a931c1ca771855436311687a0e42669bbfdea65ab18e6e093a2084f"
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
