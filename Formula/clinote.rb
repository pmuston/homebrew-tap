class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.1.0/clinote-v2.1.0-darwin-arm64.tar.gz"
      sha256 "7cb450933b78371d9e0ef2677a57b97b1c217cc2b1e6b8fff86d0085a9df1bcb"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.1.0/clinote-v2.1.0-darwin-amd64.tar.gz"
      sha256 "739b06db76d5bdac03b8020f0cefa5934b909845275fd10e8a57cbce903ccf7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v2.1.0/clinote-v2.1.0-linux-arm64.tar.gz"
      sha256 "f679a2467e0474b5e396180bfb11881f504f36f0fef74d436cd52846a08d4d7b"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v2.1.0/clinote-v2.1.0-linux-amd64.tar.gz"
      sha256 "ed073eb2ddcf6985c6476e44d836ad81ca3309e5605c533b4b35a90a87cf570d"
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
