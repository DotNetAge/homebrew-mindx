# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.63
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.63      → e.g. 2.2.0
#   v2.6.63          → e.g. v2.2.0
#   eb954b1c786c8ec9059e0086c0e6784005b0b213f946394a35e1a17da840228e → SHA256 of darwin-amd64 tarball
#   cef32d9149952ce8ae26ec6625445fe12b7bd66b3489dfa2a2332b9ca1ebda7f → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.63"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.63/mindx-2.6.63-darwin-amd64.tar.gz"
      sha256 "eb954b1c786c8ec9059e0086c0e6784005b0b213f946394a35e1a17da840228e"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.63/mindx-2.6.63-darwin-arm64.tar.gz"
      sha256 "cef32d9149952ce8ae26ec6625445fe12b7bd66b3489dfa2a2332b9ca1ebda7f"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
