cask "protoagent" do
  version "0.8.9"
  sha256 "bad1adc4223b3d6432b0a30660c9f72c640b2df2901c6f6607c76bd36aab4a78"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.9/protoagent-v0.8.9-aarch64-apple-darwin.zip"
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
