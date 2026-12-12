# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.64
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.64      → e.g. 2.2.0
#   v2.6.64          → e.g. v2.2.0
#   632da717b870330955fdcd0c5149272a199d2643df002bfa535a0e1cf72f7091 → SHA256 of darwin-amd64 tarball
#   b237391fa36c07310b9ed8c83a1790a3976112d66bdf15f38ac6063a509e92f3 → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.64"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.64/mindx-2.6.64-darwin-amd64.tar.gz"
      sha256 "632da717b870330955fdcd0c5149272a199d2643df002bfa535a0e1cf72f7091"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.64/mindx-2.6.64-darwin-arm64.tar.gz"
      sha256 "b237391fa36c07310b9ed8c83a1790a3976112d66bdf15f38ac6063a509e92f3"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
