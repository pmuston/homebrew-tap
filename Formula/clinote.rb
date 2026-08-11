class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.0.0/clinote-v2.0.0-darwin-arm64.tar.gz"
      sha256 "c24ebeef1858d22e33b17e58fd0586917beecdc1f5b23dbda9ddf3c51ec330d3"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.0.0/clinote-v2.0.0-darwin-amd64.tar.gz"
      sha256 "b736f9a1893e2c54f76d0b3fce80f9e2c2acea0d71e008c7e33b3d64108cc206"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.0.0/clinote-v2.0.0-linux-arm64.tar.gz"
      sha256 "d44236d410301276ae5a5169225a9ff47ea39d23b84a3e45b691eae3103f7911"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.0.0/clinote-v2.0.0-linux-amd64.tar.gz"
      sha256 "a9b4ec93a2ba432bb3ea0ed64d0788ab21ffe2fa5865dc00c2e305852a970c3d"
    end
  end

  def install
    bin.install "clinote"
    man1.install "clinote.1"
    # Homebrew's install_metafiles picks up LICENSE and README automatically
    # but not this, so it must be installed explicitly — otherwise the
    # attribution notices ship in the tarball and are discarded on install.
    doc.install "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match "clinote v", shell_output("#{bin}/clinote version")
  end
end
