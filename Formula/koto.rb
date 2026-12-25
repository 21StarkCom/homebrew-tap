# frozen_string_literal: true

# Ad-hoc-signed macOS build of koto, the command-line client of kotodama (meeting recording and
# transcription) for each Evinced person. The binary carries Go's linker ad-hoc signature, NOT
# Developer-ID/notarized — a formula's files install without the quarantine xattr, so Gatekeeper
# is not in the path. Built by the koto-release job of kotodama's deploy-gke.yml; publishing the
# kotodama release runs its koto-tap.yml, which bumps this entry (STARK-22474).
#
# The binary holds the koto desktop OAuth client's id and secret. Google documents the secret of
# an installed app as not secret: it proves nothing alone, and kotodama admits only verified
# evinced.com accounts, through an Internal consent screen.
class Koto < Formula
  desc "Command-line client of kotodama, the meeting transcription service"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # version / url / sha256 are rewritten when kotodama's koto-tap.yml calls the bumper — do not
  # hand-edit them.
  # Source release repo: 21StarkCom/kotodama
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/koto-v0.86.0/koto_0.86.0_darwin_arm64.zip"
  version "0.86.0"
  sha256 "1120bbc58cb8565462f5be499d39b758d01a3a4a231baa7481cd9289a850bf71"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The zip holds only the koto binary, at its root.
    bin.install "koto"
  end

  test do
    # `koto --version` prints the bare version, such as "0.80.0".
    assert_equal version.to_s, shell_output("#{bin}/koto --version").strip
  end
end
