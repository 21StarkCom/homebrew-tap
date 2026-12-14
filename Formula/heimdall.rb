# frozen_string_literal: true

# Signed (Developer ID) + notarized macOS build of heimdall: the native-APNs
# push-relay CLI. `heimdall send` fires a Mac banner AND pushes to your iPhone /
# iPad via your own APNs. Config (backend URL + send-secret) reads from the login
# Keychain (service "heimdall"), or HEIMDALL_URL / HEIMDALL_SEND_SECRET.
class Heimdall < Formula
  desc "Native-APNs push relay CLI: Mac banner + iPhone/iPad push via your own APNs"
  homepage "https://github.com/21StarkCom/homebrew-tap"
  # Source release repo: 21StarkCom/heimdall
  url "https://github.com/21StarkCom/homebrew-tap/releases/download/heimdall-v0.2.1/heimdall_v0.2.1_darwin_arm64.zip"
  version "0.2.1"
  sha256 "3d5ca37e4c7731528086b8451804378728a9f8d09eff17cad7f774566f02dd5c"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "heimdall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heimdall version")
  end
end
