# frozen_string_literal: true

# Developer ID signed Mac client for Linux desktops. The goldfinger cask owns the macOS app.
class GoldfingerVm < Formula
  desc "Operate Linux desktops over SSH or Tart from a Mac"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/goldfinger
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/goldfinger-vm-v0.26.0/goldfinger-vm_0.26.0_darwin_arm64.tar.gz"
  version "0.26.0"
  sha256 "99681e5a986b8185645909d9d259252a6d0026ed74f69855f5da64a6fd4a94d9"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "goldfinger-vm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/goldfinger-vm --version").strip
  end
end
