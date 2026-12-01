# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.54
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.54      → e.g. 2.2.0
#   v2.6.54          → e.g. v2.2.0
#   d1657f7e1d03b0ee008fe863139177c45880a539a48cf941db96b6f5f6ed3c36 → SHA256 of darwin-amd64 tarball
#   2f7adca9dde0a83bc4c0d905487e0c614a5179cd08927f37ff7e610e6d69b8f8 → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.54"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.54/mindx-2.6.54-darwin-amd64.tar.gz"
      sha256 "d1657f7e1d03b0ee008fe863139177c45880a539a48cf941db96b6f5f6ed3c36"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.54/mindx-2.6.54-darwin-arm64.tar.gz"
      sha256 "2f7adca9dde0a83bc4c0d905487e0c614a5179cd08927f37ff7e610e6d69b8f8"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
