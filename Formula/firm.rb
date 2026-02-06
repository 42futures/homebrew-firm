class Firm < Formula
  desc "Text-based work management system for technologists"
  homepage "https://github.com/42futures/firm"
  version "0.5.0"
  license "AGPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/42futures/firm/releases/download/0.5.0/firm-darwin-amd64.tar.gz"
      sha256 "0600a903c91d2c2ea3ea57754eec7b81b0e6a76574ab0778632adb841a9e39e6"
    else
      url "https://github.com/42futures/firm/releases/download/0.5.0/firm-darwin-arm64.tar.gz"
      sha256 "534d1c42e3e26e1caec8b30a400074a3d9ab1bba537094aa4e968935a3938fbf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/42futures/firm/releases/download/0.5.0/firm-linux-amd64.tar.gz"
      sha256 "2ef50f7bcc16916feef2e16391a0d07ddf52e6664d79191ed5827a1db3fa8caa"
    else
      url "https://github.com/42futures/firm/releases/download/0.5.0/firm-linux-arm64.tar.gz"
      sha256 "59df8036fbefa2c033a60bdc55a732f30df3ff5cf77688b3195b5396702ea6ac"
    end
  end

  def install
    bin.install "firm"
  end

  test do
    system "#{bin}/firm", "--version"
  end
end
