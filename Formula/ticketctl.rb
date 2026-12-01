# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of ticketctl: a Jira-only ticket
# CLI built from alfred's Jira code, for Evinced engineers. Its config is
# config.toml under $XDG_CONFIG_HOME/ticketctl, else ~/.config/ticketctl
# (`ticketctl config init` writes a template).
class Ticketctl < Formula
  desc "Jira-only ticket CLI built from alfred's Jira code"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/odin
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/ticketctl-v0.99.2/ticketctl_v0.99.2_darwin_arm64.zip"
  version "0.99.2"
  sha256 "633fe2a7fd88a6e41d0c0c03a757f09313b431a8c8b22859eb2c337656ecc93d"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ticketctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ticketctl version")
  end
end
