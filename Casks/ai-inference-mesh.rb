cask "ai-inference-mesh" do
  version "0.1.0-preview.3"
  sha256 "a40c0aed19e1c9d94e61c3764480acffeed2d2e61e8dea381a15a4cab4b5dcd9"

  url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-preview-v0.1.0-preview.3/Mesh.app.zip"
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
