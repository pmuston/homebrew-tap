class Clinote < Formula
  desc "Personal lab notebook for shell commands; runs in your browser"
  homepage "https://github.com/pmuston/clinote"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.0/clinote-v0.1.0-darwin-arm64.tar.gz"
      sha256 "5648ea10cc32325e06a55d93422368307fb870d1a01cf7ff52e159a3ce6a2be2"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.0/clinote-v0.1.0-darwin-amd64.tar.gz"
      sha256 "faa739eca42fea8e82e0268033aef0441acab4832a54d93b4254bcba9b11f741"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.0/clinote-v0.1.0-linux-arm64.tar.gz"
      sha256 "cb5d701886f72e53b5d5b14dac7d4a07229515479e35d0448bffbd031d5498b6"
    end
    on_intel do
      url "https://github.com/pmuston/clinote/releases/download/v0.1.0/clinote-v0.1.0-linux-amd64.tar.gz"
      sha256 "5dad912ea5b81cd29ca24fc19afcdc5b70b0d751955522eba5377a8af52408e4"
    end
  end

  def install
    bin.install "clinote"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/clinote version")
  end
end
