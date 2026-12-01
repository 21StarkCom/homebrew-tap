# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of ticketctl: a Jira-only ticket
# CLI built from alfred's Jira code, for Evinced engineers. Its config is
# config.toml under $XDG_CONFIG_HOME/ticketctl, else ~/.config/ticketctl
# (`ticketctl config init` writes a template).
class Ticketctl < Formula
  desc "Jira-only ticket CLI built from alfred's Jira code"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/ticketctl
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/ticketctl-v0.100.1/ticketctl_v0.100.1_darwin_arm64.zip"
  version "0.100.1"
  sha256 "ffbb8e6eaa8af4207cd55a175dce887b37a20a14959b0f8cff1d8cb8da3f3f3b"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ticketctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ticketctl version")
  end
end
