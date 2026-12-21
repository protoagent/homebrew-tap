cask "protoagent" do
  version "0.8.25"
  sha256 "f8239bb3f9d587e2764066ebd6274a39c39ec8f7e8846be3576a0e906bf832b2"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.25/protoagent-v0.8.25-aarch64-apple-darwin.zip"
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
