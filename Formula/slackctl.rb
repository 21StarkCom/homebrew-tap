# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of slackctl: a Slack client for the
# terminal on tyr's Slack package: a TUI of two tabs (Chat, Capabilities), CLI verbs, and
# `slackctl invoke` for each capability of tyr/slack/caps. Its config is config.toml under
# ~/.config/slackctl (SLACKCTL_CONFIG names another): token commands and write gates, never tokens.
class Slackctl < Formula
  desc "Slack client for the terminal, TUI and CLI, on tyr's Slack package"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/slack-client
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/slackctl-v0.4.0/slackctl_v0.4.0_darwin_arm64.zip"
  version "0.4.0"
  sha256 "4af7ee8e51481986c4fb2268ce89160ea49ea6ffa43defa01558fd95235fb3a3"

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
