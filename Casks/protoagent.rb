cask "protoagent" do
  version "0.8.18"
  sha256 "420401db0cbb5d6a6d47ea7c1f3060cc6b7058685119c87f8ce63b2d7e7ead95"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.18/protoagent-v0.8.18-aarch64-apple-darwin.zip"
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
