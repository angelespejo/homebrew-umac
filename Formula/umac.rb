class Umac < Formula
  desc "Terminal utilities for macOS"
  homepage "https://github.com/angelespejo/umac"
  license "MIT"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/angelespejo/umac/releases/download/v3.2.1/umac-macos-arm64.zip"
      sha256 "fd11e39a0d477006fd6c9b4c85feb8898df78e098533f65a3bb3fb09e55bcfdf"
    end

    on_intel do
      url "https://github.com/angelespejo/umac/releases/download/v3.2.1/umac-macos-x64.zip"
      sha256 "99ac7d9a80343a36332c4a50aca60d55e81ad797f19cdda20933bb3c83697efe"
    end
  end

  def install
    binary = Hardware::CPU.arm? ? "umac-macos-arm64" : "umac-macos-x64"
    bin.install binary => "umac"
  end

  test do
    assert_match "Version", shell_output("#{bin}/umac --version")
  end
end
