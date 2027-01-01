# frozen_string_literal: true

cask "podium" do
  version "0.3.2"
  sha256 "49d9c503e15a8b2dab0dd4552169aa10e560db08b0c66f210c108be9b3c7744b"

  # Source release repo: 21StarkCom/podium
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/podium-v0.3.2/Podium_0.3.2_darwin_arm64.zip"
  name "Podium"
  desc "Workspace for local coding agents and terminals"
  homepage "https://github.com/21StarkCom/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Podium.app"
  binary "#{appdir}/Podium.app/Contents/Resources/bin/podium"
end
