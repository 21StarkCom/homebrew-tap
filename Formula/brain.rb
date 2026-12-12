# frozen_string_literal: true

# macOS build of `brain`, the Atlas CLI (`21StarkCom/atlas`, the `@atlas/cli` package).
# node ESM — no bun-compile; the zip ships a `pnpm deploy` tree (dist + node_modules incl.
# the native modules better-sqlite3 and @lancedb/lancedb-darwin-arm64, signed (Developer ID)
# + notarized in the release zip) plus the runtime command registry at docs/specs/cli-contract/.
# The lancedb module installed in the keg carries an ad hoc signature: it is a dylib, so on
# install Homebrew rewrites its install name to the opt path and re-signs it ad hoc.
# better-sqlite3 is a bundle, which has no install name, so it keeps its Developer ID signature.
# Released from `cli-v*` tags on its own version line; the desktop app's `desktop-v*` line
# releases apart from it, so the two numbers can differ.
class Brain < Formula
  desc "Atlas CLI — the second-brain engine (ingest, index, retrieve, review)"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/atlas
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/brain-v0.39.0/brain_0.39.0_darwin_arm64.zip"
  version "0.39.0"
  sha256 "778b979f068cd97840c17245f7b3a16b0bb562bdf487dbaf09f16cdb5b7aba4c"

  depends_on arch: :arm64 # ships signed arm64 native modules (lancedb, better-sqlite3)
  depends_on :macos
  depends_on "node" # brain is node ESM; the keg node runs dist/bin.js

  def install
    # The zip is the runnable pnpm-deploy tree (dist/, node_modules/ with relative
    # workspace symlinks, package.json) plus docs/specs/cli-contract/ which brain reads
    # at runtime. Keep the layout intact under libexec and wrap the entry point; ATLAS_ROOT
    # pins the cli-contract root so resolution never depends on install-dir walk-up.
    libexec.install Dir["*"]
    (bin/"brain").write <<~SH
      #!/bin/bash
      export ATLAS_ROOT="#{libexec}"
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/dist/bin.js" "$@"
    SH
    (bin/"brain").chmod 0755
  end

  service do
    # Once a day at 02:30, get the latest of every vault (brain 0.37.0 or later): fast-forward
    # each vault's clone from origin, then sync it. A clone the operator works in moves only
    # when it is clean; else the run skips its pull and still syncs it. A Mac that sleeps at
    # 02:30 runs the job when it wakes. No run at load, so the job runs once a day.
    run [opt_bin/"brain", "vaults", "pull"]
    run_type :cron
    cron "30 2 * * *"
    run_at_load false
    # Nobody waits on this job, so launchd may throttle its CPU and I/O.
    process_type :background
    # A LaunchAgent's default PATH lacks /opt/homebrew/bin, so brain's `git` would be /usr/bin's.
    # The wrapper runs node by its full path.
    environment_variables PATH: std_service_path_env
    # Each run appends one summary line per vault here. brain's own rotated log (`logs.dir`)
    # records each run's start and end, with timestamps.
    log_path "~/.local/state/atlas/logs/vaults-sync-service.log"
    error_log_path "~/.local/state/atlas/logs/vaults-sync-service.log"
  end

  test do
    # `brain version` prints `brain <version>`; assert it against the formula's version —
    # version-agnostic (never a hardcoded string), answered before the registry loads.
    assert_match version.to_s, shell_output("#{bin}/brain version")
  end
end
