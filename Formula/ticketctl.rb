# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of ticketctl: one ticket CLI
# for Jira and ClickUp, built in 21StarkCom/tracker-control from alfred's ticket
# code, for Evinced engineers. Its config is config.toml under
# $XDG_CONFIG_HOME/ticketctl, else ~/.config/ticketctl (`ticketctl config init`
# writes a template).
class Ticketctl < Formula
  desc "Ticket CLI for Jira and ClickUp, built from alfred's ticket code"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/tracker-control
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/ticketctl-v0.103.0/ticketctl_v0.103.0_darwin_arm64.zip"
  version "0.103.0"
  sha256 "83b83d37f38c304da02aff9b39c1b4da55bc59b1d8d94062acc0036a3a0c3fd2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ticketctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ticketctl version")
  end
end
