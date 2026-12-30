# frozen_string_literal: true

cask "podium" do
  version "0.2.0"
  sha256 "1cfe5039cd8e203955a2304fae5e4e127ca40f8639d1651e504d922d6c6e0aee"

  # Source release repo: 21StarkCom/podium
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/podium-v0.2.0/Podium_0.2.0_darwin_arm64.zip"
  name "Podium"
  desc "Workspace for local coding agents and terminals"
  homepage "https://github.com/21StarkCom/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Podium.app"
  binary "#{appdir}/Podium.app/Contents/Resources/bin/orca", target: "podium"
end
