class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.3/clinote-v0.1.3-darwin-arm64.tar.gz"
      sha256 "59c581f58f7fa23fd1b7a3c6e0a8aa7b7624af28ffaffaf5a9b7fc811ccdaee1"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.3/clinote-v0.1.3-darwin-amd64.tar.gz"
      sha256 "f7f36c40e5966c005313965032311b735791de68365445bd866b66a75589160a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.3/clinote-v0.1.3-linux-arm64.tar.gz"
      sha256 "a553c0ccda9b1057a156a3af101b8bd868dd44032ebbbc12d8822798931ab75b"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.3/clinote-v0.1.3-linux-amd64.tar.gz"
      sha256 "864f513941b57ea6b74eed2868fd5117e257f55bd775ff04aea0c1317af9fdfb"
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
