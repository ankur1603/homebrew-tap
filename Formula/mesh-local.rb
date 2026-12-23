class MeshLocal < Formula
  desc "Build and run the Mesh menu bar app and inference portal locally"
  homepage "https://github.com/ankur1603/ai-inference-mesh"
  url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-local-v0.1.0-preview.6/mesh-source.tar.gz"
  version "0.1.0-preview.6"
  sha256 "e42a0fdd90b0e651c91abfdc250f16e4fc9908b92b509042919ed9f3fe6b5693"

  revision 1
  preserve_rpath

  depends_on "go" => :build
  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "bash"
  depends_on "wireguard-tools"

  resource "runtime" do
    url "https://github.com/ankur1603/ai-inference-mesh/releases/download/mesh-local-v0.1.0-preview.6/mesh-runtime-arm64.tar.gz"
    sha256 "fef1b40e5ccf59d353c2d136b3cee4bd4e711ccc1472d5ad3826972104f3cca4"
  end

  def install
    deps = buildpath/"deps"
    resource("runtime").stage deps
    # Optional Tcl extensions are unused by MLX and have non-relocatable IDs.
    (deps/"python/lib/itcl4.3.5").rmtree
    (deps/"python/lib/thread3.0.4").rmtree
    ENV["GOCACHE"] = buildpath/"go-cache"
    system "/bin/bash", "macos/formula-build.sh", libexec/"Mesh.app", deps, version.to_s
    (bin/"mesh-local").write <<~SH
      #!/bin/bash
      set -e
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
      Automatic daily updates are enabled in the app menu.
    EOS
  end

  test do
    runtime = libexec/"Mesh.app/Contents/Resources/runtime"
    assert_equal version.to_s, shell_output("#{runtime}/mesh version").strip
    system runtime/"mesh-vpn", "bootstrap", "request", "-h"
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"Mesh.app"
  end
end
