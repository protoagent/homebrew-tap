cask "protoagent" do
  version "0.8.19"
  sha256 "f94af2cd3e0bd946af4da349bdb049ad92c5d67074e35359f6d6bce3dd1f61ce"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.19/protoagent-v0.8.19-aarch64-apple-darwin.zip"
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
