# frozen_string_literal: true

# Signed (Developer ID) + notarized + STAPLED macOS build of Kotodama Recorder, the menu bar app that
# records a call on a person's own Mac and sends it to kotodama. An Electron app, so it ships as a
# cask. It nests two programs in Contents/Helpers: kotodama-tap.app, which records the sound, and its
# own copy of `koto`, which signs in and uploads. The cask exposes NO `binary`: `koto` is its own
# formula and must not be shadowed.
#
# Released from the source repo's `desktop-v*` tags (its `v*` tags release the service and `koto`).
cask "kotodama-recorder" do
  # version / url / sha256 are release-specific. A person runs the bumper after each release (the
  # README's caller table), which publishes the zip as a release of this tap — do not hand-edit them.
  version "0.12.0"
  sha256 "0d941d5bb16c0b4fe3d239f605086e7a6ffc67a84db14698d97d4a9a10dedf6b"

  # Source release repo: 21StarkCom/kotodama
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/kotodama-recorder-v0.12.0/Kotodama-Recorder_0.12.0_darwin_arm64.zip"
  name "Kotodama Recorder"
  desc "Menu bar app that records a call and sends it to kotodama"
  homepage "https://github.com/21StarkCom/homebrew-tap"

  depends_on arch: :arm64 # the shipped bundle is a signed arm64 Mach-O
  depends_on macos: :sequoia # min macOS 15 (the app's LSMinimumSystemVersion); bare symbol == ">="

  app "Kotodama Recorder.app"

  uninstall quit: "com.21stark.kotodama-recorder"

  # `brew uninstall --zap` only. Application Support/Kotodama Recorder holds the settings, the log and
  # the recordings, also the ones that are not in kotodama yet: the zap moves them to the Trash. Start
  # at login registers the app with `SMAppService.mainApp`, which outlives the bundle, so the zap
  # deletes that login item by its display name through System Events (macOS asks for the terminal's
  # Automation access). The sign-in stays: the app shares it with the `koto` formula.
  zap login_item: "Kotodama Recorder",
      trash:      [
        "~/Library/Application Support/Kotodama Recorder",
        "~/Library/Caches/com.21stark.kotodama-recorder",
        "~/Library/HTTPStorages/com.21stark.kotodama-recorder",
        "~/Library/Preferences/com.21stark.kotodama-recorder.plist",
        "~/Library/Saved Application State/com.21stark.kotodama-recorder.savedState",
      ]
end
