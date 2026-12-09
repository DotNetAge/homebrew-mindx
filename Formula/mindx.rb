# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.61
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.61      → e.g. 2.2.0
#   v2.6.61          → e.g. v2.2.0
#   c5bacb756506b634944fae2856ba183052e4d661e96dd76dbb0b706ddd61aa7e → SHA256 of darwin-amd64 tarball
#   43428f05ff6ad2d4985f6e816e2c0464ac9d05698e2301b043eb77fb5ebfaf01 → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.61"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.61/mindx-2.6.61-darwin-amd64.tar.gz"
      sha256 "c5bacb756506b634944fae2856ba183052e4d661e96dd76dbb0b706ddd61aa7e"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.61/mindx-2.6.61-darwin-arm64.tar.gz"
      sha256 "43428f05ff6ad2d4985f6e816e2c0464ac9d05698e2301b043eb77fb5ebfaf01"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
