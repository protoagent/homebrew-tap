cask "protoagent" do
  version "0.8.24"
  sha256 "4636e2ec26ff399c67007ba02617bd98968aa7c300a76770d0ed7d2b5f3916c1"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.24/protoagent-v0.8.24-aarch64-apple-darwin.zip"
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
