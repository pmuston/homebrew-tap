class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.7/clinote-v0.1.7-darwin-arm64.tar.gz"
      sha256 "23ad566019474c8a2ea1ae4c1cec0c55d58bfc24580158c2b3d6f51c63e25174"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.7/clinote-v0.1.7-darwin-amd64.tar.gz"
      sha256 "68f6fc6d778f05cc04e87664842bc8b05a0b3e146c40fde32e79d7486c5ba3f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.7/clinote-v0.1.7-linux-arm64.tar.gz"
      sha256 "cbf600df3a8e25bc562719d05188aa8031be0474a2e34b95c816f3af401760b5"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.7/clinote-v0.1.7-linux-amd64.tar.gz"
      sha256 "75de916f1eb41f83adfc6481528535df442670a3c4cc5bf6b31349eef3082d53"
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
