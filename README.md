# Ankur's Homebrew tap

A shared Homebrew repository for macOS applications in `Casks/` and
command-line tools in `Formula/`. Register it once with `brew tap ankur1603/tap`.

## Mesh

The first signed macOS release is pending. Once `Casks/ai-inference-mesh.rb`
is present, review its URL and checksum. On Homebrew versions requiring
explicit trust, trust the individual cask before installing.

```sh
brew trust --cask ankur1603/tap/ai-inference-mesh
brew install --cask ankur1603/tap/ai-inference-mesh
```

Open Mesh.app and choose **Launch at Login** in its menu if desired.
**Open Dashboard** follows the active local port, including when 8086 is busy.

[Mesh source](https://github.com/ankur1603/ai-inference-mesh)
