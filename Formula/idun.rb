# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of the idun personal-ops maintenance CLI.
class Idun < Formula
  desc "Personal-ops CLI for GitHub identities, seat rotation, and housekeeping"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/idun
  # Probe of the partial CI run; never merge.
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/idun-v0.186.0/idun_v0.186.0_darwin_arm64.zip"
  version "0.186.0"
  sha256 "f45e3978332e2358d5effc3bb1b14ecf18ae6a6d5ada31498b7d4833334e70e9"

  depends_on arch: :arm64
  depends_on macos: :golden_gate # the release Mac's Homebrew bun builds it for macOS 27.0; bare symbol == ">="

  def install
    bin.install "idun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/idun --version")
  end
end
