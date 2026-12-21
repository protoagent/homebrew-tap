cask "protoagent" do
  version "0.8.26"
  sha256 "167836490dd8926bb3aaacc8d2dafdfbe1d7457327025b86c9d17b613d7cd719"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.26/protoagent-v0.8.26-aarch64-apple-darwin.zip"
  name "protoagent"
  desc "Native desktop app for managing CLI coding agent sessions"
  homepage "https://protoagent.app"

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "protoagent.app"
  binary "#{appdir}/protoagent.app/Contents/MacOS/protoagent"

  caveats <<~EOS
    protoagent.app is ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS blocks the first launch, install with --no-quarantine or run:
      xattr -dr com.apple.quarantine "#{appdir}/protoagent.app"
  EOS
end
