cask "protoagent" do
  version "0.8.16"
  sha256 "c199912274661cf039d9090078182cee33e4c7301979e039cc5ef6eeea82f62d"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.16/protoagent-v0.8.16-aarch64-apple-darwin.zip"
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
