# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of slackctl: a Slack client for the
# terminal on tyr's Slack package: a TUI of two tabs (Chat, Capabilities), CLI verbs, and
# `slackctl invoke` for each capability of tyr/slack/caps. Its config is config.toml under
# ~/.config/slackctl (SLACKCTL_CONFIG names another): token commands and write gates, never tokens.
class Slackctl < Formula
  desc "Slack client for the terminal, TUI and CLI, on tyr's Slack package"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/slack-client
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/slackctl-v0.3.0/slackctl_v0.3.0_darwin_arm64.zip"
  version "0.3.0"
  sha256 "54ded681e92841ff785146b4c8a86692b820e66b6c8603ae5192992d8881ea4c"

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
