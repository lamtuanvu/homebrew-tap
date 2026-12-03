class Pacer < Formula
  desc "Subscription budget routing for AI coding agents"
  homepage "https://github.com/lamtuanvu/pacer"
  version "0.21.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-darwin-arm64"
      sha256 "299720a652ace078cc772136a3aaa443d5b83671f5ada5794b474593a06e333e"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-core-darwin-arm64"
        sha256 "ede1ebb8152d9f1cec0f58a016d86fd7dbcba4f56b23ad8022faff9f86c1bab0"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-darwin-x64"
      sha256 "7c652e64eb6d3bb8375ba30d53e5cb7b21d24570af224889736f0b1b83bf7347"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-core-darwin-x64"
        sha256 "6ee8b0c2c4d7c99e6930a4031232ef3d42058ddb4ecdb483c27f329dd490d3fc"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-linux-arm64"
      sha256 "93b0338f0b722c7c8c8b4214406d81891856a42112f7e736915f7d2f353fb684"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-core-linux-arm64"
        sha256 "2665e306539ddbf54cff468d1f04f4aec51df2f43f80927128bafe3b729677f1"
      end
    end

    on_intel do
      url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-linux-x64"
      sha256 "5cf95f4866b8aaec5ebbec5c5bcf9d01945099e5e56ec1c31be4e7714fb18a83"
      resource "pacer-core" do
        url "https://github.com/lamtuanvu/pacer/releases/download/v0.21.0/pacer-core-linux-x64"
        sha256 "1b15d0fb8020531dfdd2114b36e2aaaef5a57000402449dfc35d38ce17de86f8"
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
