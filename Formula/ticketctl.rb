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
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/ticketctl-v0.108.0/ticketctl_v0.108.0_darwin_arm64.zip"
  version "0.108.0"
  sha256 "74f41bb3e9d3ce4557e6750ca9320bf60162054cf346674b8c56c52a25b64124"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ticketctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ticketctl version")
  end
end
