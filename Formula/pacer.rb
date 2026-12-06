class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.21.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-darwin-arm64"
      sha256 "60418a90e5b6dcc9499f91471c538cfbf8f6c37ffef9d2e0cc12dc3cc65ebf6c"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-core-darwin-arm64"
        sha256 "64ea2ae0bfb350a275e362130c4c12ae8698f673b7729fdd68ddd33f451010a9"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-darwin-x64"
      sha256 "3fb3064e10542c040b6b93aa6aee644bc765da9461e729e1a1687b554830fe43"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-core-darwin-x64"
        sha256 "ae6aeac77d52cd44775007a3a5764f35e3a6ac4891d7566eb1dac05d89ff9e88"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-linux-arm64"
      sha256 "8674ea328c32762eee9ed010513b5cb4205f4c0ed4ead891bbea95c8f92acae3"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-core-linux-arm64"
        sha256 "fbba5ff06aa2ab242a2067665f2d70f555662d0b706999562320b42fd783de12"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-linux-x64"
      sha256 "f10f7989d7bc1c56a98bc274973eb396e3120bb97d8d6561783bfcb6308de80d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.3/pacer-core-linux-x64"
        sha256 "c5ad4642f2a21ec3840776964900b77e4b9b11c0b3c532c59210ceb5f3b1672e"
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
