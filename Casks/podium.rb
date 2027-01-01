# frozen_string_literal: true

cask "podium" do
  version "0.3.3"
  sha256 "174c99fd78bf48310b30db12357e7230395c05fd0267da4e86b5b350a19605a3"

  # Source release repo: 21StarkCom/podium
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/podium-v0.3.3/Podium_0.3.3_darwin_arm64.zip"
  name "Podium"
  desc "Workspace for local coding agents and terminals"
  homepage "https://github.com/21StarkCom/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Podium.app"
  binary "#{appdir}/Podium.app/Contents/Resources/bin/podium"
end
