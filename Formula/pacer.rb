class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.26.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-darwin-arm64"
      sha256 "13af08fe6c150e7b7adebb76ddd010bfaebbd059af19da93e138c6b925f50b5a"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-core-darwin-arm64"
        sha256 "4b7686de548c8ec5d94a49edbd6fc396ed7442bd772ff8a979cbefffe75fa395"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-darwin-x64"
      sha256 "40f8bea1caae51c090cbac6ed59a8df85bc288f11771a265567d6417a6453564"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-core-darwin-x64"
        sha256 "a5a95b42084ed1a72d1d73957827801ba9ef4bbb8e3b791535f18eff77740429"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-linux-arm64"
      sha256 "cda9ef09bb46475237ab72432fd0542a47e515aac38d9e203df9407cd440407d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-core-linux-arm64"
        sha256 "50b3d274b9769e2771be8463ed3da4c18900d319af71a864a55fa4d37465f2f8"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-linux-x64"
      sha256 "ed82812dd02a58b1bd5504e5e895f5f9921d94e9f78f50a1fdeba3263bf7117f"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.0/pacer-core-linux-x64"
        sha256 "373f6f26ed489497119fd881a336507e4a028bf116e818fff2fc5d0f7a23519e"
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
