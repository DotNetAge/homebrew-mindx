# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.53
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.53      → e.g. 2.2.0
#   v2.6.53          → e.g. v2.2.0
#   e9e2e84ae12119efe53853c0972a52ca4e29b0bbb57b267d1463b5519fe65de1 → SHA256 of darwin-amd64 tarball
#   a33a3488cb05777253deb3cd1477fcb87f99e953e386d7d651431ce44ca06c2e → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.53"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.53/mindx-2.6.53-darwin-amd64.tar.gz"
      sha256 "e9e2e84ae12119efe53853c0972a52ca4e29b0bbb57b267d1463b5519fe65de1"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.53/mindx-2.6.53-darwin-arm64.tar.gz"
      sha256 "a33a3488cb05777253deb3cd1477fcb87f99e953e386d7d651431ce44ca06c2e"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
