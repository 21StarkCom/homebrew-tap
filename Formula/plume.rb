# frozen_string_literal: true

# Pure-Go document toolkit: one plume-<format> driver per format (xlsx, docx,
# pdf, pptx). Cross-compiled darwin/arm64 build (Go linker ad-hoc signature).
class Plume < Formula
  desc "Document toolkit CLIs: xlsx, docx, pdf and pptx read/write drivers"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/plume
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/plume-v0.14.1/plume_v0.14.1_darwin_arm64.tar.gz"
  version "0.14.1"
  sha256 "ff05f300479468152b1fc4eac3d87a3b77436d796cbecd2074f549df4828fa40"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The plume dispatcher, a bare name that plume-* does not match, and the drivers, globbed
    # so the install tracks the tool set as new plume-* drivers are added. Dir drops the
    # dispatcher from a release that does not ship it.
    bin.install Dir["plume", "plume-*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plume-pdf version")
  end
end
