class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.21.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-darwin-arm64"
      sha256 "98e02e5090860e59477cdd77d913366342e9444f3a97513a92b82677b72a798d"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-core-darwin-arm64"
        sha256 "54d47ed156e276f49aec7bf6a2899ebc66908691f8f1ed2f940bc76d5a40c68c"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-darwin-x64"
      sha256 "3f2370d4ee300d4666eee6a6bd1f5fda337ff0b3cdea789a265ad7b4b98f2319"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-core-darwin-x64"
        sha256 "4b69e3c37ddd05acc196b5ed76616848d5ed98b8a306b3b03620a36d88e3ecf5"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-linux-arm64"
      sha256 "324a28d343834d109fbf6f62dd2382eed82833cec09e9e7f0c5fd63408be17f9"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-core-linux-arm64"
        sha256 "d10f92350edff875d4f58580f9970396e3d8c0bce2a837fe783d9b645bd51763"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-linux-x64"
      sha256 "789543c7868dea9ad8a58d2621876c851ef7d265a1e29a2de9cb5b02876da7d1"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.2/pacer-core-linux-x64"
        sha256 "9e1dce4b71f8beba7a6f8049d7f74e33dfd8a78f8ab2ac1672dbdb50b7217915"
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
