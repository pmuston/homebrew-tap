class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.2/clinote-v0.1.2-darwin-arm64.tar.gz"
      sha256 "f8a15dcd9e34228ed942ac9e8841429b9ccb5ceb5d68a68741bceaf577183d91"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.2/clinote-v0.1.2-darwin-amd64.tar.gz"
      sha256 "e25138808df9a241450705cd1a350deeacdf321cde8ea7b1888693273262db87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.2/clinote-v0.1.2-linux-arm64.tar.gz"
      sha256 "db1068276a98c8e2adf98b970c5b98b12b0242d9e89c483732a3b28b2c6e8ec9"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.2/clinote-v0.1.2-linux-amd64.tar.gz"
      sha256 "19a2ef219764d1399a938cebdadf5ce40791c059af66cf2644d0e9c6fbaf099d"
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
