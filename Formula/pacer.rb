class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.20.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-darwin-arm64"
      sha256 "a7563fb4ebe81978c664574f0ce68c31cce89fad44cd7fca1123f60ac12cc75e"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-core-darwin-arm64"
        sha256 "177dca72b127d3eac90fc23b6e533dbea1cb564a5b12de05c726e5d763667f6a"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-darwin-x64"
      sha256 "37c98b65f42e92bdf4ca09dd5bf219acea9cfdac5e3fb463e38e93b0614e89e0"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-core-darwin-x64"
        sha256 "19f8314010fd5dce669bbf0fd00380269309bef9ac96bd7deca285a1d6cfaea6"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-linux-arm64"
      sha256 "eaed7a9c32dd19c6e913a530fb0bcd5b7190846469c1f056601a042df108f33d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-core-linux-arm64"
        sha256 "a043dada9a551abea0dcf3ae9c863625150d8caf10d1f893a558e01ae402ec83"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-linux-x64"
      sha256 "a606d532a6b863ddccf7c0d0bdbca9732dc044442f8ee95585d1bb28799140f7"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.20.2/pacer-core-linux-x64"
        sha256 "70d91fb2f6962cc016713055d1835c12658d2728216675d1280442b5299938df"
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
