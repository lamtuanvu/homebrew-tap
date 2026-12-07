class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.21.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-darwin-arm64"
      sha256 "c544cb0bee3c5e779ed18566ef630ef6462d3af506ebb8e92274dbda649707ca"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-core-darwin-arm64"
        sha256 "acd18fb194604fb6f1efb9bd6080cb0787b1f988ca23536ef7987c0de825340e"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-darwin-x64"
      sha256 "c83bfdcc48f917ae00181842917d01ee6f849d080d51051ac3f6e982751d9a31"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-core-darwin-x64"
        sha256 "153e6016e98099520946a918395b64831d1ec1f2b3eeeba663b65cdb1f22da0c"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-linux-arm64"
      sha256 "4c88233a055860707a915f025a54b499ebf440369197756ed2c6392b59175e29"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-core-linux-arm64"
        sha256 "f48bd804680bc286a925679d066b7f4ec9c48b4f56d9364ec7f07edac309c61d"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-linux-x64"
      sha256 "6afb8136a6722e2948c53dcd1442e067e019733de0e674983dcc441906779a4d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.5/pacer-core-linux-x64"
        sha256 "c4c6b2d0c119fa9ddc51bc6977565be9ee96d5664a3dc222fa2388120a4fc0ba"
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
