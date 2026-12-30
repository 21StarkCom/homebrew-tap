# frozen_string_literal: true

cask "podium" do
  version "0.3.0"
  sha256 "102c6e18d857d4c293a6fda728d3c813c75b43339f30e8a1c2bc01b67d0cd3c9"

  # Source release repo: 21StarkCom/podium
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/podium-v0.3.0/Podium_0.3.0_darwin_arm64.zip"
  name "Podium"
  desc "Workspace for local coding agents and terminals"
  homepage "https://github.com/21StarkCom/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Podium.app"
  binary "#{appdir}/Podium.app/Contents/Resources/bin/podium"
end
