cask "protoagent" do
  version "0.8.22"
  sha256 "0bca15504c39e52b67050cee19a3b2b61cccb6ce3170b299130e04ad4f4a1f64"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.22/protoagent-v0.8.22-aarch64-apple-darwin.zip"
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
