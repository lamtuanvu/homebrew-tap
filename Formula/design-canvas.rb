class DesignCanvas < Formula
  desc "Canvas where coding agents draft UI boards and people review them"
  homepage "https://github.com/lamtuanvu/design-canvas"
  url "https://github.com/lamtuanvu/design-canvas/releases/download/v0.1.0/design-canvas-0.1.0.tar.gz"
  sha256 "1beb211f7411a81628af28a629665ce4eca7c19e37ec40a22ee8ad577c6b3520"
  license "Apache-2.0"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"design-canvas").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("bun")}/bun" "#{libexec}/src/cli.ts" "$@"
    SH
  end

  def caveats
    <<~EOS
      Connect Design Canvas to Claude Code, Codex or OpenCode:
        design-canvas setup
      Board screenshots and checks use Google Chrome. If Chrome is not in /Applications,
      set DESIGN_CANVAS_BROWSER to a Chrome executable.
    EOS
  end

  test do
    assert_match '"onPath"', shell_output("#{bin}/design-canvas skill status")
  end
end
