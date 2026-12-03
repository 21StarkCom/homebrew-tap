# frozen_string_literal: true

# Ad-hoc-signed macOS build of muxctl, the control-API CLI of the mux-control repo. This
# formula was named hermod up to 0.52.0 (STARK-19541): it keeps a `hermod` link to muxctl.
class Muxctl < Formula
  desc "TypeScript CLI + engine for the cmux control API: spawn/split, todos, orphans"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/mux-control
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/muxctl-v0.61.2/muxctl_v0.61.2_darwin_arm64.zip"
  version "0.61.2"
  sha256 "e07332baba5621189232e44fa745aaca00408592b1c79e2e560694124127b1ea"

  # No `urd` dependency: muxctl runs `urd` only for `ticket --repo <name>`, and says so in its
  # error when urd is missing. The caveats name the install line.
  depends_on arch: :arm64
  depends_on macos: :golden_gate # the release Mac's Homebrew bun builds it for macOS 27.0; bare symbol == ">="

  def install
    bin.install "muxctl"
    bin.install_symlink "muxctl" => "hermod"
  end

  def caveats
    <<~EOS
      `muxctl ticket --repo <name>` finds the repo's checkout with `urd`, which this formula
      does not install. Install it to use that flag (or pass `--cwd <path>` instead):
        brew install 21StarkCom/tap/urd
      Run that line also when urd came in as an older muxctl's dependency, so that
      `brew autoremove` keeps it.
    EOS
  end

  test do
    assert_equal "muxctl v#{version}", shell_output("#{bin}/muxctl version").strip
    assert_equal "muxctl v#{version}", shell_output("#{bin}/hermod version").strip
  end
end
