class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.6/clinote-v0.1.6-darwin-arm64.tar.gz"
      sha256 "e0a66ef5799bd92b30a9b6b3c62621f04baea55db7c46bc449ac2ac73a1d6eb0"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.6/clinote-v0.1.6-darwin-amd64.tar.gz"
      sha256 "26b733976feb397f5fd89ba38cc77a0fae839ecc49ff5b68d66361b6507b8dd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.6/clinote-v0.1.6-linux-arm64.tar.gz"
      sha256 "a4fdf301b417765935fddaf3f12794ae51d80241a67e2f1966b9cf45d18d0e56"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.6/clinote-v0.1.6-linux-amd64.tar.gz"
      sha256 "b7554bcbf583550b2eff335ff795d2545eae4d6c6365586519b2301effe6549e"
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
