# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.56
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.56      → e.g. 2.2.0
#   v2.6.56          → e.g. v2.2.0
#   661d485fef43c16e3dcae5a4cb3fdb150d7c4917be0c962cc280b9d4dde00eaa → SHA256 of darwin-amd64 tarball
#   19725cd2e8a2d05d79d825fc67e38019990c5f5e11f625c22a52cabeab40fc12 → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.56"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.56/mindx-2.6.56-darwin-amd64.tar.gz"
      sha256 "661d485fef43c16e3dcae5a4cb3fdb150d7c4917be0c962cc280b9d4dde00eaa"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.56/mindx-2.6.56-darwin-arm64.tar.gz"
      sha256 "19725cd2e8a2d05d79d825fc67e38019990c5f5e11f625c22a52cabeab40fc12"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
