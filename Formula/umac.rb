class Umac < Formula
  desc "Terminal utilities for macOS"
  homepage "https://github.com/angelespejo/umac"
  license "MIT"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/angelespejo/umac/releases/download/v3.2.0/umac-macos-arm64.zip"
      sha256 "f3245ddd2f2b22595e8000ab2a141ef522671a62742aa532ac920a68d7fef565"
    end

    on_intel do
      url "https://github.com/angelespejo/umac/releases/download/v3.2.0/umac-macos-x64.zip"
      sha256 "153e1255b4400b466bace9417975b5ec0ca2bb6979cfb24d5832917fee055601"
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
