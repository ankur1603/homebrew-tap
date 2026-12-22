cask "ai-inference-mesh" do
  version "0.1.0-preview.2"
  sha256 "d4f58d34f0386b10140e8aced56d56417ecb8b39ddd5b63aefeb94141bc17929"

  url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-preview-v0.1.0-preview.2/Mesh.app.zip"
  name "Mesh"
  desc "Run distributed inference on a local network"
  homepage "https://github.com/ankur1603/ai-inference-mesh"

  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mesh.app"

  caveats <<~EOS
    Preview without Apple notarization. Gatekeeper may block launch. Daily updates use Homebrew while Mesh runs in /Applications.
    Open Mesh from Applications. Enable Launch at Login in the menu bar if desired.
    Quit any existing Mesh portal before starting the app.
  EOS
end
