# frozen_string_literal: true

# Linux x86_64 build of koto, the command-line client of kotodama (meeting recording and
# transcription), for the devbox. Its own formula because a url cannot sit in an on_linux block
# (hermod ADR 0013); Formula/koto.rb is the macOS build. A static Go binary, unsigned: Linux has
# no Gatekeeper. Built by the koto-release job of kotodama's deploy-gke.yml (STARK-22474).
#
# The binary holds the koto desktop OAuth client's id and secret, which Google documents as not
# secret for an installed app (see Formula/koto.rb). On a host with no browser, sign in with
# `koto login --no-browser`.
class KotoLinux < Formula
  desc "Command-line client of kotodama, the meeting transcription service, for Linux"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # version / url / sha256 are rewritten when kotodama's koto-tap.yml calls the bumper with
  # --asset-suffix linux_amd64.zip (the README's caller table) — do not hand-edit them.
  # Source release repo: 21StarkCom/kotodama
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/koto-linux-v0.89.0/koto_0.89.0_linux_amd64.zip"
  version "0.89.0"
  sha256 "9eb6e3a0833d5d79f3e0547e89f59e9933b75e4add1611b8404ef4d3113052a1"

  depends_on arch: :x86_64 # kotodama's release builds linux/amd64
  depends_on :linux

  def install
    # The zip holds only the koto binary, at its root.
    bin.install "koto"
  end

  test do
    # `koto --version` prints the bare version, such as "0.80.0".
    assert_equal version.to_s, shell_output("#{bin}/koto --version").strip
  end
end
