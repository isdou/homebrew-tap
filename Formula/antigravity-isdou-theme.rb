class AntigravityIsdouTheme < Formula
  desc "Minimalist UI overhaul, Chinese localization & workflow suite for Google Antigravity"
  homepage "https://theme.isdou.dev/"
  url "https://github.com/isdou/antigravity-isdou-theme/releases/download/v1.2.2/antigravity-isdou-theme-v1.2.2.zip"
  sha256 "3954177bead79f087aec978b80208e31eb303fb9513c789224fc52346481c79b"
  license "MIT"

  depends_on "node@22"

  def install
    libexec.install Dir["*"]
    (bin/"antigravity-isdou-theme").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node@22"].opt_bin}/node" --disable-warning=ExperimentalWarning "#{libexec}/install.mjs" "$@"
    EOS
    chmod 0755, bin/"antigravity-isdou-theme"
  end

  def caveats
    <<~EOS
      Activate and subscribe to automatic updates with:
        antigravity-isdou-theme install --auto-update

      For English UI only:
        antigravity-isdou-theme install --without i18n --auto-update

      Revert cleanly anytime:
        antigravity-isdou-theme uninstall
    EOS
  end

  test do
    assert_match "antigravity-isdou-theme CLI Usage", shell_output("#{bin}/antigravity-isdou-theme --help")
  end
end
