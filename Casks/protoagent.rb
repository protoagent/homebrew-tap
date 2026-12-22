cask "protoagent" do
  version "0.8.27"
  sha256 "177852eb11f1d85e7388d14d23e3f339e10c75ecc01249ea3c2c353ceed5c122"

  url "https://github.com/protoagent/protoagent/releases/download/v0.8.27/protoagent-v0.8.27-aarch64-apple-darwin.zip"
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
