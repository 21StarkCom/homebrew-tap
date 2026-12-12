# frozen_string_literal: true

# Linux x86_64 build of valkyrie, the agent-launcher CLI from the idun repo, for the devbox. Its own
# formula because a url cannot sit in an on_linux block (hermod ADR 0013);
# Formula/valkyrie.rb is the macOS build. idun's release-darwin.sh cross-compiles it
# (idun docs/specs/vm-app.md, "The Linux release").
class ValkyrieLinux < Formula
  desc "Agent launchers for Claude Code, Codex and agy, Linux x86_64 build"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/idun
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/valkyrie-linux-v0.38.1/valkyrie_0.38.1_linux_x64.zip"
  version "0.38.1"
  sha256 "0bd6f7bc140ff61fbcea5020b1635caed5ff2a20be39114ca93f01bdcc22c3de"

  # valkyrie drives tmux itself, but the agents it launches run `muxctl` (`msg`, `rename`,
  # `poison-pill`); muxctl-linux installs that `muxctl`.
  depends_on "21starkcom/tap/muxctl-linux"
  depends_on arch: :x86_64 # bun build --compile --target=bun-linux-x64
  depends_on :linux

  def install
    bin.install "valkyrie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/valkyrie --version")
  end
end
