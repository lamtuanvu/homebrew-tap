class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.26.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-darwin-arm64"
      sha256 "2f530830bf3981e557134790d5e058031bc47a1a34050ddde5a189ed02e9f30a"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-core-darwin-arm64"
        sha256 "8b0881e65c69d085b8a1899337c30b6df102aad38dc20e102d150cd5f6a16f31"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-darwin-x64"
      sha256 "e2ca85951d6a1fc1e47ce4221658d042d05afebac87bb8117f8a0efde2206712"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-core-darwin-x64"
        sha256 "518255c05d58797dd86efd839555252035f8e0a000042a44d403102b0254a4bd"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-linux-arm64"
      sha256 "c844237a7ef6ec5ed62e9140fab0260ecf1abe830d5d263259ba1868440151f3"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-core-linux-arm64"
        sha256 "e6b76393c83d582646e6fb98a6d6ad0340bf85225b9a9421df6e7b5a481f44b2"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-linux-x64"
      sha256 "d5b4e2a91d7c66af2414018b485c44d169711c687b35e03f7b643d992ec6d078"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.26.2/pacer-core-linux-x64"
        sha256 "8e584bf0c74e80b360d2f5fed837b981c25f3f51a2fabaea16382cf158c98aef"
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
