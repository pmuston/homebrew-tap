class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.1/clinote-v0.1.1-darwin-arm64.tar.gz"
      sha256 "37bbf32e5f9116356fd0023ebdea9938f482157e276caaa4ed1a2fb83c6a8eed"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.1/clinote-v0.1.1-darwin-amd64.tar.gz"
      sha256 "294cbb7713beedc2229d956c7fd66582b914b615f4b66d8bc0747011488deab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.1/clinote-v0.1.1-linux-arm64.tar.gz"
      sha256 "27385877b0684770e78dbb85e50f6ace2caee16c49aed60c1462f30ff3630d57"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.1/clinote-v0.1.1-linux-amd64.tar.gz"
      sha256 "ec7b55894a2c4c3f2971e8b818062034347e28fa18c0dce0e7be5ed6778ec654"
    end
  end

  def install
    bin.install "clinote"
    # Homebrew's install_metafiles picks up LICENSE and README automatically
    # but not this, so it must be installed explicitly — otherwise the
    # attribution notices ship in the tarball and are discarded on install.
    doc.install "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match "clinote v", shell_output("#{bin}/clinote version")
  end
end
