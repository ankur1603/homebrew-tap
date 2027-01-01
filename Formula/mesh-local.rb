class MeshLocal < Formula
  desc "Build and run the Mesh menu bar app and inference portal locally"
  homepage "https://github.com/ankur1603/ai-inference-mesh"
  url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-local-v0.1.0-preview.26/mesh-source.tar.gz"
  version "0.1.0-preview.26"
  sha256 "5f7d8b3fe09b877e5855c4ef96e046b9fa8992bbafedaf6535ff485ef6e297c4"

  preserve_rpath

  depends_on "go" => :build
  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "bash"
  depends_on "wireguard-tools"

  resource "runtime" do
    url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-local-v0.1.0-preview.25/mesh-runtime-arm64.tar.gz"
    sha256 "d46115229c3e7a0c4f7a6a2886c81cf7ce5e97d40376938d98962e9f31b82661"
  end

  resource "wireguard" do
    url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-local-v0.1.0-preview.26/mesh-wireguard-arm64.tar.gz"
    sha256 "180c1008769c79c2c0b9083057a333edefe5538c0257377fac84ef4ce633a022"
  end

  def install
    deps = buildpath/"deps"
    resource("runtime").stage deps
    resource("wireguard").stage do
      system "/usr/bin/install", "-m", "0755", "mesh-vpn", deps/"mesh-vpn"
    end
    # Optional Tcl extensions are unused by MLX and have non-relocatable IDs.
    (deps/"python/lib/itcl4.3.5").rmtree
    (deps/"python/lib/thread3.0.4").rmtree
    ENV["GOCACHE"] = buildpath/"go-cache"
    system "/bin/bash", "macos/formula-build.sh", libexec/"Mesh.app", deps, version.to_s
    (bin/"mesh-local").write <<~SH
      #!/bin/bash
      set -e
      if [[ "$1" == --version || "$1" == version ]]; then
        exec "#{opt_libexec}/Mesh.app/Contents/Resources/runtime/mesh" version
      fi
      if [[ "$1" == reset ]]; then
        if [[ -n "$MESH_DATA_DIR" ]]; then
          echo "Recovery supports only the default Mesh data directory." >&2
          exit 2
        fi
        if [[ "$#" != 2 || ! "$2" =~ ^--(layers|leave|all)$ ]]; then
          echo "Usage: mesh-local reset --layers | --leave | --all" >&2
          exit 2
        fi
        exec /usr/bin/open -n "#{opt_libexec}/Mesh.app" --args "$@"
      fi
      exec /usr/bin/open "#{opt_libexec}/Mesh.app" --args "$@"
    SH
  end

  def post_install
    # Homebrew updates Python INSTALLER metadata and library paths after install.
    system "/usr/bin/codesign", "--force", "--sign", "-", libexec/"Mesh.app"
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"Mesh.app"
  end

  def caveats
    <<~EOS
      Quit other copies of Mesh, then run mesh-local to start the menu bar app.
      Select Open Dashboard and optionally Launch at Login. The existing Mesh
      data directory is reused. The loopback portal opens without a password.
      Mesh checks for updates about once an hour while open and relaunches
      after installing an automatic update.
      An older WireGuard service needs a one-time administrator-approved
      companion upgrade to enable renewal without repeated prompts.
      Reset & Recovery requires confirmation before removing local data.
    EOS
  end

  test do
    runtime = libexec/"Mesh.app/Contents/Resources/runtime"
    assert_equal version.to_s, shell_output("#{runtime}/mesh version").strip
    assert_equal version.to_s, shell_output("#{bin}/mesh-local --version").strip
    system runtime/"mesh-vpn", "bootstrap", "request", "-h"
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"Mesh.app"
  end
end
