cask "protoagent" do
  version "0.8.10"
  sha256 "0cc4c8ef106af2074dcc8c4283677b607328b76b387165080002ef07ddfe6ffa"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.10/protoagent-v0.8.10-aarch64-apple-darwin.zip"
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
