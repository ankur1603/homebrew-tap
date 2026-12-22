cask "ai-inference-mesh" do
  version "0.1.0-preview.5"
  sha256 "0b1894d0310f7b8785a46fef2f8a87b14eea27e7f00b694530044f44030e8f5a"

  url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-preview-v0.1.0-preview.5/Mesh.app.zip"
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
