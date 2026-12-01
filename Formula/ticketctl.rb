# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of ticketctl: a Jira-only ticket
# CLI built from alfred's Jira code, for Evinced engineers. Its config is
# config.toml under $XDG_CONFIG_HOME/ticketctl, else ~/.config/ticketctl
# (`ticketctl config init` writes a template).
class Ticketctl < Formula
  desc "Jira-only ticket CLI built from alfred's Jira code"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/odin
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/ticketctl-v0.100.0/ticketctl_v0.100.0_darwin_arm64.zip"
  version "0.100.0"
  sha256 "5da3072da7f1ce47041657ece2e5f48f1d281cadefae7dfe1616ccfe7557cabd"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ticketctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ticketctl version")
  end
end
