class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.4/clinote-v0.1.4-darwin-arm64.tar.gz"
      sha256 "58f164cf5600abd4d4c53ae5bd9b8b5f00d6054b20cfa4390c43fdd4f6f8668e"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.4/clinote-v0.1.4-darwin-amd64.tar.gz"
      sha256 "7b82c57eed977bd303b37bf647bf6c63a406569361442da4cce62c731df0debb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.4/clinote-v0.1.4-linux-arm64.tar.gz"
      sha256 "ac9a73139679f3ea3604e4a12e7639c4f164df5dfdb0288295f0b91862eb1d8f"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.4/clinote-v0.1.4-linux-amd64.tar.gz"
      sha256 "198f214516bf2f5a62a925c9c1039643ae541f2fee3b2aca88a5bc8feb43e296"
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
