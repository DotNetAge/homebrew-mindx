# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.62
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.62      → e.g. 2.2.0
#   v2.6.62          → e.g. v2.2.0
#   92cd2311fd7e7735fe4abd4318e381455c3e1e39b0aa495baf7298cdb0d50169 → SHA256 of darwin-amd64 tarball
#   074a27e68f01b1bd44f6dc7bf627edefa7956ea01299ae6cfb4acd2a4929720a → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.62"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.62/mindx-2.6.62-darwin-amd64.tar.gz"
      sha256 "92cd2311fd7e7735fe4abd4318e381455c3e1e39b0aa495baf7298cdb0d50169"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.62/mindx-2.6.62-darwin-arm64.tar.gz"
      sha256 "074a27e68f01b1bd44f6dc7bf627edefa7956ea01299ae6cfb4acd2a4929720a"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
