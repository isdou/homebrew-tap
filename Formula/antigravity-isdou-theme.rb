class AntigravityIsdouTheme < Formula
  desc "Minimalist UI overhaul, Chinese localization & workflow suite for Google Antigravity"
  homepage "https://isdou.github.io/antigravity-isdou-theme/"
  url "https://github.com/isdou/antigravity-isdou-theme/releases/download/v0.6.4/antigravity-isdou-theme-v0.6.4.zip"
  sha256 "f830a4972625ba1a3791e80ff5f68d5f699fc1684ce8e868844c40bfde6acc64"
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
