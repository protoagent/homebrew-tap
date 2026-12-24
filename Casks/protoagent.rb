cask "protoagent" do
  version "0.8.29"
  sha256 "7e44cfabaf9ff03ccc57bf1d0cc852a7bf137f4824b7723182dce1a2b7d7615a"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.29/protoagent-v0.8.29-aarch64-apple-darwin.zip"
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
