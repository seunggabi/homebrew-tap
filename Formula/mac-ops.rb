class MacOps < Formula
  desc "macOS system optimization CLI tool"
  homepage "https://github.com/seunggabi/mac-ops"
  url "https://github.com/seunggabi/mac-ops/releases/download/v2.0.1/patched.tar.gz"
  sha256 "6efb2752ec48a5d64823ee16d74fe9dd8edd081cbc23ead0380419ae6d334244"
  license "MIT"

  depends_on :macos

  def install
    libexec.install Dir["*"]
    (bin/"mac-ops").write <<~EOS
      #!/bin/zsh
      exec "#{libexec}/bin/mac-ops" "$@"
    EOS
    chmod 0755, bin/"mac-ops"
  end

  def caveats
    <<~EOS
      To enable scheduled cleanup, run:
        mac-ops install

      Full Disk Access is optional; without it, protected folders are skipped.
      For the scheduled agent, add /bin/zsh in System Settings >
      Privacy & Security > Full Disk Access (adding the mac-ops script
      has no effect). This gives every zsh script Full Disk Access.
      See https://github.com/seunggabi/mac-ops#full-disk-access-optional
    EOS
  end

  test do
    assert_match "mac-ops v", shell_output("#{bin}/mac-ops version")
  end
end
