# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of valkyrie, the agent-launcher CLI from the idun repo.
class Valkyrie < Formula
  desc "Agent launchers: Claude Code and Codex sessions in tabs and worktrees"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/idun
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/valkyrie-v0.28.1/valkyrie_0.28.1_darwin_arm64.zip"
  version "0.28.1"
  sha256 "c54137bd57199e98cfd0a830af158227458ccf069df90d21fd6e1b4e75cae20e"

  # valkyrie runs `muxctl` to open, name and read each cmux tab, and the agents it launches run it
  # too. Tap-qualified: a bare name resolves to homebrew/core first, and is ambiguous when another
  # tap ships a `muxctl`.
  depends_on "21starkcom/tap/muxctl"
  depends_on arch: :arm64
  depends_on macos: :golden_gate # the release Mac's Homebrew bun builds it for macOS 27.0; bare symbol == ">="

  def install
    bin.install "valkyrie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/valkyrie --version")
  end
end
