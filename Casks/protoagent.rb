cask "protoagent" do
  version "0.8.11"
  sha256 "ea95e308fe2363591d941ab287e0defafa2582be96483ea29c61435d451ee56d"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.11/protoagent-v0.8.11-aarch64-apple-darwin.zip"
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
