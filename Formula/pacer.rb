class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.25.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-darwin-arm64"
      sha256 "2f4059d196a9f5dbfe10f62da59559fce9f99ebf23362e6032596cb7d9942c45"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-core-darwin-arm64"
        sha256 "06c2d5e46d97f6d8aba02128bc338e2f7f29704197dddda510168e9e72eeae26"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-darwin-x64"
      sha256 "ffeac92236b8c6f6c69862b71b355b129628ed7d3c3782577c5b7efa63ad479f"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-core-darwin-x64"
        sha256 "123f55d3e1d9d429edcd6ef5fe154511b7032a3de74cee01f6e4ce771cc7c40c"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-linux-arm64"
      sha256 "e4cfe3916623df3d709de21bd6ef33ca13e4c9ce36b88d8b0d1e8c6987a5ec91"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-core-linux-arm64"
        sha256 "a411ffcd48629a9567a160ebb56237890cf2584ad36563fe434109617117fff5"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-linux-x64"
      sha256 "6d7fc52f312adb1f21d3cbc3492de734e950c0b125cd108be8d283b7c89fb856"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.25.0/pacer-core-linux-x64"
        sha256 "27a3a0be7077582e017d2b890fdfcc461eb4dea95ceb80048cd3dff22d07d0e9"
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
