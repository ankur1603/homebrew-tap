# Ankur's Homebrew tap

A shared Homebrew repository for macOS applications in `Casks/` and
command-line tools in `Formula/`. Register it once with `brew tap ankur1603/tap`.

## Mesh

Check that `Casks/ai-inference-mesh.rb` exists before installation. Review its
release URL and checksum. On Homebrew versions requiring
explicit trust, trust the individual cask before installing.

```sh
brew trust --cask ankur1603/tap/ai-inference-mesh
brew install --cask ankur1603/tap/ai-inference-mesh
```

Open Mesh.app and choose **Launch at Login** in its menu if desired.
**Open Dashboard** follows the active local port, including when 8086 is busy.

Mesh checks for updates in the app and asks before installing. To check
manually use **Check for Updates…**. The cask declares `auto_updates true`
so routine Homebrew upgrades leave updates to Mesh.

The Mesh release workflow generates the cask and `updates/mesh.xml` together.
Keep the signed XML byte-for-byte intact. Run `python3 scripts/check_mesh.py`
to check that both reference the same version and download. The publisher
verifies signatures and computes the archive checksum.

[Mesh source](https://github.com/ankur1603/ai-inference-mesh)
