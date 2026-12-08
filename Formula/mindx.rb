# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.60
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.60      → e.g. 2.2.0
#   v2.6.60          → e.g. v2.2.0
#   ee1a1dba5cd16dc97a3a1d57c7beacd3ee3776a7731bd35df0c7f52b62bffaea → SHA256 of darwin-amd64 tarball
#   e18e9aa7d941aed3ca93bda1558c091823e179239a8dfd3e985fa05a4211ed4e → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.60"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.60/mindx-2.6.60-darwin-amd64.tar.gz"
      sha256 "ee1a1dba5cd16dc97a3a1d57c7beacd3ee3776a7731bd35df0c7f52b62bffaea"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.60/mindx-2.6.60-darwin-arm64.tar.gz"
      sha256 "e18e9aa7d941aed3ca93bda1558c091823e179239a8dfd3e985fa05a4211ed4e"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
