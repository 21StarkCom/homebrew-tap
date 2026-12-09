# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of slackctl: a Slack client for the
# terminal, a TUI and CLI verbs on tyr's Slack package. Its config is config.toml under
# ~/.config/slackctl (SLACKCTL_CONFIG names another): token commands and write gates, never tokens.
class Slackctl < Formula
  desc "Slack client for the terminal, TUI and CLI, on tyr's Slack package"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/slack-client
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/slackctl-v0.2.0/slackctl_v0.2.0_darwin_arm64.zip"
  version "0.2.0"
  sha256 "ffc7913d372ae5d11d930516df887edda3d7a3ec2a93f8cc84a78d9646a672b6"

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
