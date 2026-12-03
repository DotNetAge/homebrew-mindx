# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.57
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.57      → e.g. 2.2.0
#   v2.6.57          → e.g. v2.2.0
#   619080b97e656171f1b225ab16273ad3584766695c0323ada0e42ea712b334bb → SHA256 of darwin-amd64 tarball
#   0d830557ddc1c5149fd9cf3dde15c2c06dd2a5a06c0ac3f5c844a7274280ee38 → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.57"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.57/mindx-2.6.57-darwin-amd64.tar.gz"
      sha256 "619080b97e656171f1b225ab16273ad3584766695c0323ada0e42ea712b334bb"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.57/mindx-2.6.57-darwin-arm64.tar.gz"
      sha256 "0d830557ddc1c5149fd9cf3dde15c2c06dd2a5a06c0ac3f5c844a7274280ee38"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
