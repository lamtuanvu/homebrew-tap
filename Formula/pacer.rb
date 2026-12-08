class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-darwin-arm64"
      sha256 "ae9017cadd0248482d6676a3f8450f402ea9cf7bb085a0c4907839180d5252af"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-core-darwin-arm64"
        sha256 "8ff4b9cd2265de4b93c9e92d8c87d6fca9324013beb1250a49d2dc2975f76f67"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-darwin-x64"
      sha256 "335150e10019be66aeca99ba2d3b174db9b062b44fc49434d82f3eccdc3ca4fe"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-core-darwin-x64"
        sha256 "b77b3bfc66ab666182d717d4d8961d1823b01b5bd804c9442a9aba8d04b555b9"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-linux-arm64"
      sha256 "edd4c3204603249c585af32e892cb453669e371a2c6b3368d50eb3dd6eee3add"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-core-linux-arm64"
        sha256 "56504a123622f430a8ab789566aefda65b5d42350aa2061ec6292cd1c1198f53"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-linux-x64"
      sha256 "5b42e56bdde1921d38e2144e502eabc48d925f69b2513cd12ac3e536847a2b7f"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.22.0/pacer-core-linux-x64"
        sha256 "0594a5819801d84d1014f6eba126fd713383e866357921188ded4eeeedc25b6c"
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
