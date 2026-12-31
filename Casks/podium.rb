# frozen_string_literal: true

cask "podium" do
  version "0.3.1"
  sha256 "b78ea1af914c8c593124768350d17290662ef2a83ef1d84eb80d957a7c325594"

  # Source release repo: 21StarkCom/podium
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/podium-v0.3.1/Podium_0.3.1_darwin_arm64.zip"
  name "Podium"
  desc "Workspace for local coding agents and terminals"
  homepage "https://github.com/21StarkCom/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Podium.app"
  binary "#{appdir}/Podium.app/Contents/Resources/bin/podium"
end
