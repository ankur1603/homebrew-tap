# Ankur's Homebrew tap

A shared Homebrew repository for macOS applications in `Casks/` and
command-line tools in `Formula/`. Register it once with `brew tap ankur1603/tap`.

## Mesh from source (recommended)

Use an Apple silicon Mac with macOS 14 or later, a current Homebrew installation
and Apple Command Line Tools with Swift. Quit any previous Mesh app before
starting this one. Keep your existing Mesh data directory. If your old app
has Launch at Login enabled, turn it off before switching to the new copy.

```sh
brew tap ankur1603/tap
brew update
brew trust --formula ankur1603/tap/mesh-local
brew install --formula ankur1603/tap/mesh-local
mesh-local
```

Review the [formula](https://github.com/ankur1603/homebrew-tap/blob/main/Formula/mesh-local.rb)
before trusting it. Older Homebrew versions without a trust command can skip that step.
The formula builds the Swift menu app and Go portal locally using vendored
Go modules. The hash-pinned Apple silicon dependency archive includes portable
Python, macOS 14 MLX wheels and the compiled WireGuard companion. This is a
preview without Apple Developer ID signing or notarization.

Use the menu bar icon to **Open Dashboard**, configure **Launch at Login**,
and manage **Update Daily with Homebrew**. When enabled, the app checks the
Mesh tap once a day while running. Quit and run `mesh-local` again after an
upgrade. The app lives under `/opt/homebrew/opt/mesh-local/libexec/Mesh.app`.
Opening the old copy under /Applications still starts the cask. The enrollment
and settings pages use loopback and open without a password by default.

To upgrade manually, run `brew update` and then
`brew upgrade --formula ankur1603/tap/mesh-local`. To test the installed
package, run `brew test ankur1603/tap/mesh-local`. The formula and the old
cask have different package names. Uninstalling the old cask is optional.

## Earlier macOS 26 cask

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
