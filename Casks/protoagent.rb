cask "protoagent" do
  version "0.8.23"
  sha256 "5687697e24c68a1fb490c56f7bc33754f7ffbc1149696867e053d165580f098d"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.23/protoagent-v0.8.23-aarch64-apple-darwin.zip"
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
