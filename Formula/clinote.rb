class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.0/clinote-v2.2.0-darwin-arm64.tar.gz"
      sha256 "4cfc751c23135a89d13cec1a4240cff9f7a3b80e3a45296c90d9c85681701d03"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.0/clinote-v2.2.0-darwin-amd64.tar.gz"
      sha256 "2fc32121e8f8c96ac9a0dbd92e1f6885edbf070cfe284096af87f58ede9614c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.0/clinote-v2.2.0-linux-arm64.tar.gz"
      sha256 "5e53178a4caa4e4028a317c277d17a28fa6f2926d976d603d18d23d3215bef35"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.0/clinote-v2.2.0-linux-amd64.tar.gz"
      sha256 "49f447083ee1b2b29491b50835fb72a1c09c431ed79c833e838118fc10f03ee1"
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
