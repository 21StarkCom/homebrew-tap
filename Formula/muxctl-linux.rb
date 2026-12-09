# frozen_string_literal: true

# Linux x86_64 build of muxctl, the control-API CLI of the mux-control repo, for the devbox's
# tmux (mux-control ADR 0012). Its own formula because a url cannot sit in an on_linux block
# (mux-control ADR 0013); Formula/muxctl.rb is the macOS build. This formula was named
# hermod-linux up to 0.52.0 (STARK-19541): it keeps a `hermod` link to muxctl.
class MuxctlLinux < Formula
  desc "TypeScript CLI + engine for the cmux control API, on Linux through tmux"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/mux-control
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/muxctl-linux-v0.63.0/muxctl_v0.63.0_linux_x64.zip"
  version "0.63.0"
  sha256 "0510775eb2260ce1729ee0233be9f5e74cc4b91b373e7f936bf21e17d3b56a53"

  # No `urd-linux` dependency: muxctl runs `urd` only for `ticket --repo <name>`, and says so
  # in its error when urd is missing. The caveats name the install line.
  depends_on arch: :x86_64 # bun build --compile --target=bun-linux-x64
  depends_on :linux

  def install
    bin.install "muxctl"
    bin.install_symlink "muxctl" => "hermod"
  end

  def caveats
    <<~EOS
      `muxctl ticket --repo <name>` finds the repo's checkout with `urd`, which this formula
      does not install. Install it to use that flag (or pass `--cwd <path>` instead):
        brew install 21StarkCom/tap/urd-linux
      Run that line also when urd came in as an older muxctl's dependency, so that
      `brew autoremove` keeps it.
    EOS
  end

  test do
    assert_equal "muxctl v#{version}", shell_output("#{bin}/muxctl version").strip
    assert_equal "muxctl v#{version}", shell_output("#{bin}/hermod version").strip
  end
end
