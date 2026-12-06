class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.21.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-darwin-arm64"
      sha256 "0a8f955a532ada0b52f921c2de571d8dec2fdc8a21e58031e16efe5de0bbd149"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-core-darwin-arm64"
        sha256 "15915e9ca29568f2f44a30c61a9a4627a25fc944081fa1f4afbed1597bbbf091"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-darwin-x64"
      sha256 "990e216b759372f394da1bdd9599354c11bf16c03ad001d44fd323870813a95e"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-core-darwin-x64"
        sha256 "9c62bd26e85c0dd3147eb335368bc2902028b75cbc3b8e6d9937bdc10c1c1184"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-linux-arm64"
      sha256 "b600d29a316889651d44348e2419f25a4ebb7a7806633885585fb2bfb99fc940"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-core-linux-arm64"
        sha256 "420ef14e08179eae217ac14df48e44e3c13864996a896b4c959eb987d3a2294a"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-linux-x64"
      sha256 "b05b3645795534c79bc377b5f7207f8f8b93a8c72ee6e5a27c9988bba9bd4739"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.1/pacer-core-linux-x64"
        sha256 "28c0134f2137895bcbf2b206abb6fd7afe85fddba8d78c9c47ea513d73d64070"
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
