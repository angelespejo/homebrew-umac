class Umac < Formula
  desc "Terminal utilities for macOS"
  homepage "https://github.com/angelespejo/umac"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/angelespejo/umac/releases/download/v#{version}/umac-macos-arm64.zip"
      sha256 "a101eb880676e3e0c72556a5f9bc7a7e5278f64e2e4dc10109f4ebb53d53ceaf"
    end

    on_intel do
      url "https://github.com/angelespejo/umac/releases/download/v#{version}/umac-macos-x64.zip"
      sha256 "c83a84b2cbb37f1b9c9a7b920cdd7c7f984f32a9203b28e9d483aed2f350201f"
    end
  end

  depends_on :macos

  def install
    binary = Hardware::CPU.arm? ? "umac-macos-arm64" : "umac-macos-x64"
    bin.install binary => "umac"
  end

  test do
    assert_match "Version", shell_output("#{bin}/umac --version")
  end
end
