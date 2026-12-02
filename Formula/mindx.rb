# typed: false
# frozen_string_literal: true
# Template: DotNetAge/mindx/v2.6.55
# Placeholders (replaced by CI/release script):
#   DotNetAge/mindx  → e.g. DotNetAge/mindx
#   2.6.55      → e.g. 2.2.0
#   v2.6.55          → e.g. v2.2.0
#   f2dcdf15f1a34eb3d81d01258df26dcdba4a158f477b18bd146b1ed957be6143 → SHA256 of darwin-amd64 tarball
#   fe1bc9eda88235c18afa25b4a17f6631ef668c56e9f8ecd14325caa6124d2dc6 → SHA256 of darwin-arm64 tarball
#
# Tap repo: https://github.com/DotNetAge/homebrew-mindx

class Mindx < Formula
  desc "MindX - AI-native multi-agent conversation platform"
  homepage "https://github.com/DotNetAge/mindx"
  license "MIT"
  version "2.6.55"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.55/mindx-2.6.55-darwin-amd64.tar.gz"
      sha256 "f2dcdf15f1a34eb3d81d01258df26dcdba4a158f477b18bd146b1ed957be6143"
    end

    if Hardware::CPU.arm?
      url "https://github.com/DotNetAge/mindx/releases/download/v2.6.55/mindx-2.6.55-darwin-arm64.tar.gz"
      sha256 "fe1bc9eda88235c18afa25b4a17f6631ef668c56e9f8ecd14325caa6124d2dc6"
    end
  end

  def install
    bin.install "mindx"
  end

  test do
    assert_match "MindX", shell_output("#{bin}/mindx --help")
  end
end
