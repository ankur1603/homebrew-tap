# Ankur's Homebrew tap

A shared Homebrew repository for macOS applications in `Casks/` and
command-line tools in `Formula/`. Register it once with `brew tap ankur1603/tap`.

## Mesh

The Apple silicon preview requires macOS 26 or later. It includes a WireGuard
companion and has no Apple notarization. Gatekeeper may block launch.
Review [the cask URL and checksum](Casks/ai-inference-mesh.rb). On Homebrew versions requiring
explicit trust, trust the individual cask before installing.

```sh
brew trust --cask ankur1603/tap/ai-inference-mesh
brew install --cask ankur1603/tap/ai-inference-mesh
```

The preview checks daily for Homebrew upgrades while running in /Applications.
Use **Update Daily with Homebrew** to opt out. Quit and reopen Mesh after an upgrade.

Open Mesh.app and choose **Launch at Login** in its menu if desired.
**Open Dashboard** follows the active local port, including when 8086 is busy.

[Mesh source](https://github.com/ankur1603/ai-inference-mesh)
