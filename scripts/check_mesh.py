"""Check the generated cask against the signed feed without executing Ruby."""
from pathlib import Path
import re
import sys
from xml.etree import ElementTree as ET


def check(root: Path) -> None:
    cask = root / "Casks/ai-inference-mesh.rb"
    feed = root / "updates/mesh.xml"
    if not cask.exists() and not feed.exists():
        return  # Before the first release.
    if not cask.is_file() or not feed.is_file():
        raise ValueError("Publish the Mesh cask and feed together")
    text = cask.read_text()

    def field(key):
        matches = re.findall(rf'^\s*{key}\s+"([^"]+)"\s*$', text, re.MULTILINE)
        if len(matches) != 1:
            raise ValueError(f"Expected exactly one {key} in {cask}")
        return matches[0]

    version = field("version")
    if not re.fullmatch(r"\d+\.\d+\.\d+", version) or not re.fullmatch(r"[a-f0-9]{64}", field("sha256")):
        raise ValueError("Invalid release version or SHA-256")
    if not re.search(r"^\s*auto_updates true\s*$", text, re.MULTILINE):
        raise ValueError("The Sparkle-managed cask must declare auto_updates")
    item = ET.parse(feed).find("channel/item")
    if item is None or item.findtext("{*}shortVersionString") != version:
        raise ValueError("Homebrew and Sparkle advertise different versions")
    enclosure = item.find("enclosure")
    url = field("url")
    if enclosure is None or enclosure.get("url") != url or not url.startswith("https://"):
        raise ValueError("Homebrew and Sparkle must use the same HTTPS download")


if __name__ == "__main__":
    check(Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1])
