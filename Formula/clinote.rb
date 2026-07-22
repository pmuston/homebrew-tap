class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.5/clinote-v0.1.5-darwin-arm64.tar.gz"
      sha256 "114562b8a7b9068b8576346ca1098968a02f8e84d083bd9e5beeaf7727ddd4c9"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.5/clinote-v0.1.5-darwin-amd64.tar.gz"
      sha256 "cc807df18ccc6a847df1d3f01b8f08856271d63b649c00ec712d8ecc78e01deb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.5/clinote-v0.1.5-linux-arm64.tar.gz"
      sha256 "09950bd9c01bca4b616185727b97d504c78e6af8176f9f189bf6965d95805897"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.5/clinote-v0.1.5-linux-amd64.tar.gz"
      sha256 "d0741565b621eef224bdfa61e95e2477c60c9776018e046ecda0e5c1ba522bc3"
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
