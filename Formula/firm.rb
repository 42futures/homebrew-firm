class Firm < Formula
  desc "Text-based work management system for technologists"
  homepage "https://github.com/42futures/firm"
  version "0.4.0"
  license "AGPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/42futures/firm/releases/download/0.4.0/firm-darwin-amd64.tar.gz"
      sha256 "70f742ec8d7044d07dab479c7f20cdb16cc3e3667d3063f95a072d8a2641d1d2"
    else
      url "https://github.com/42futures/firm/releases/download/0.4.0/firm-darwin-arm64.tar.gz"
      sha256 "052381b0ba1f4c9f7efd87388bff436fd65217fa3799f8646f211a04d9cabbe9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/42futures/firm/releases/download/0.4.0/firm-linux-amd64.tar.gz"
      sha256 "a9a567f62466cd3b01da724dab4dcf0219957514c669aa98de572f9a1f088d8f"
    else
      url "https://github.com/42futures/firm/releases/download/0.4.0/firm-linux-arm64.tar.gz"
      sha256 "df17516bdc819460d73c1d5a788d4cec0566a5f11379f127ece6de20d278b4a1"
    end
  end

  def install
    bin.install "firm"
  end

  test do
    system "#{bin}/firm", "--version"
  end
end
