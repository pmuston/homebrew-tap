class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "2.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.1/clinote-v2.2.1-darwin-arm64.tar.gz"
      sha256 "81e8624d5c45a80e7e0b94e352304eef452c76ea8e6808c3ba03998f38d71cf6"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.1/clinote-v2.2.1-darwin-amd64.tar.gz"
      sha256 "7d9878402dadb2503bbd974e989068d63ab95e81ebdc567ab3199c3d0535c654"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.1/clinote-v2.2.1-linux-arm64.tar.gz"
      sha256 "00c23911255b7d7caf77411b005357e6fe3d3355cfc88ab5c06ec9e713ed67e6"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.2.1/clinote-v2.2.1-linux-amd64.tar.gz"
      sha256 "2ba27a1752f99518b358d047279084dcb683a09735f4df87fb6795f966223c90"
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
