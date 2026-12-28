# frozen_string_literal: true

# Developer ID signed Mac client for Linux and Windows desktops.
# It also manages Linux VMs with Tart. The goldfinger cask owns the macOS app.
class GoldfingerVm < Formula
  desc "Operate Linux and Windows desktops over SSH from a Mac"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/goldfinger
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/goldfinger-vm-v0.32.0/goldfinger-vm_0.32.0_darwin_arm64.tar.gz"
  version "0.32.0"
  sha256 "6b991776d57f459dfafd6c803d77ea399c12c735e809ea3f445381af948e36ee"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "goldfinger-vm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/goldfinger-vm --version").strip
  end
end
