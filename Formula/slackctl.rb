# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of slackctl: the Slack Lists calls
# of tyr's Slack package, on the command line. Its config is config.toml under
# ~/.config/slackctl (SLACKCTL_CONFIG names another): token commands, never tokens.
class Slackctl < Formula
  desc "Slack Lists CLI over tyr's Slack package"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/slack-client
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/slackctl-v0.1.0/slackctl_v0.1.0_darwin_arm64.zip"
  version "0.1.0"
  sha256 "87c19ca2230715659dc8428017359494865de1e45964798639fded120f3c26e1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The zip holds slackctl and a README.md; only the binary is installed.
    bin.install "slackctl"
  end

  test do
    # `slackctl version` prints "slackctl v<version>".
    assert_match "slackctl v#{version}", shell_output("#{bin}/slackctl version")
  end
end
