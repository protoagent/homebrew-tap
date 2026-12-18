class Protoagent < Formula
  desc "Native desktop app and daemon for managing CLI coding agent sessions"
  homepage "https://protoagent.app"
  version "0.8.11"
  license "GPL-3.0-only"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/protoagent/protoagent/releases/download/v0.8.11/protoagent-v0.8.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35a68833dd8a1521aaa2f3e18e267ff985d0728ff4b0e9f03ec6fcc5aae47efc"
    end
  end

  def install
    bin.install "protoagent", "protoagentd", "protoagent-ui"
    prefix.install "LICENSE"
    (share/"applications").install "protoagent.desktop"
    (share/"icons/hicolor/scalable/apps").install "protoagent.svg"
  end

  def caveats
    <<~EOS
      To add protoagent to your desktop application menu, link the .desktop file and icon:
        mkdir -p ~/.local/share/applications ~/.local/share/icons/hicolor/scalable/apps
        ln -sf #{opt_share}/applications/protoagent.desktop ~/.local/share/applications/
        ln -sf #{opt_share}/icons/hicolor/scalable/apps/protoagent.svg ~/.local/share/icons/hicolor/scalable/apps/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/protoagent --version")
  end
end
