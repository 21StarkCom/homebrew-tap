# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of ticketctl: a Jira-only ticket
# CLI built from alfred's Jira code, for Evinced engineers. Its config is
# config.toml under $XDG_CONFIG_HOME/ticketctl, else ~/.config/ticketctl
# (`ticketctl config init` writes a template).
class Ticketctl < Formula
  desc "Jira-only ticket CLI built from alfred's Jira code"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/odin
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/ticketctl-v0.99.1/ticketctl_v0.99.1_darwin_arm64.zip"
  version "0.99.1"
  sha256 "0e4da51901896bfcd04e43b644c05d68e0d559357d73dcf7ba4d9611a7a62ad7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ticketctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ticketctl version")
  end
end
