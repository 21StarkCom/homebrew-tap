# frozen_string_literal: true

# Developer ID signed Mac client for Linux and Windows desktops.
# It also manages Linux VMs with Tart. The goldfinger cask owns the macOS app.
class GoldfingerVm < Formula
  desc "Operate Linux and Windows desktops over SSH from a Mac"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/goldfinger
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/goldfinger-vm-v0.31.0/goldfinger-vm_0.31.0_darwin_arm64.tar.gz"
  version "0.31.0"
  sha256 "6752715f75d2fa258eb15aba69b91d425178a6ea5f587a984c564de0d775be93"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "goldfinger-vm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/goldfinger-vm --version").strip
  end
end
