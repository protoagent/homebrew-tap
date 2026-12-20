cask "protoagent" do
  version "0.8.21"
  sha256 "5af66c49cbbbf842fa27513d6603530f3ce7e77f7624b63fb265fcc9a2507234"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.21/protoagent-v0.8.21-aarch64-apple-darwin.zip"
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
