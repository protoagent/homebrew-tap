cask "protoagent" do
  version "0.8.28"
  sha256 "7a166679137737d39c2d7bb8ac6dffb5b70c07e2c65dce3a08307db9cda1ee1d"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.28/protoagent-v0.8.28-aarch64-apple-darwin.zip"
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
