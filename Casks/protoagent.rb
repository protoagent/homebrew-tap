cask "protoagent" do
  version "0.8.12"
  sha256 "24131f7962e2b5aa69d455bf5542591bae86cc70d08b1e8663bad63087547055"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.12/protoagent-v0.8.12-aarch64-apple-darwin.zip"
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
