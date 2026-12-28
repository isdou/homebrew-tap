class AntigravityIsdouTheme < Formula
  desc "Minimalist UI overhaul, Chinese localization & workflow suite for Google Antigravity"
  homepage "https://theme.isdou.dev/"
  url "https://github.com/isdou/antigravity-isdou-theme/releases/download/v1.2.8/antigravity-isdou-theme-v1.2.8.zip"
  sha256 "ffa10ce105a86af332a2d088cfdb7ff6465da1c83c506b392324179ca4ed0cc3"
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
