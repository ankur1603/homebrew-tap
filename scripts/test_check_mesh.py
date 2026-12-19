import tempfile
import unittest
from pathlib import Path

from check_mesh import check


class ReleaseTest(unittest.TestCase):
    def test_generated_pair(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            check(root)
            cask = root / "Casks/ai-inference-mesh.rb"
            feed = root / "updates/mesh.xml"
            cask.parent.mkdir()
            feed.parent.mkdir()
            cask.write_text('version "1.2.3"\nsha256 "' + "a" * 64 +
                            '"\nurl "https://example.org/Mesh.zip"\nauto_updates true\n')
            with self.assertRaisesRegex(ValueError, "together"):
                check(root)
            xml = ('<rss xmlns:sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle">'
                   '<channel><item><sparkle:shortVersionString>1.2.3</sparkle:shortVersionString>'
                   '<enclosure url="https://example.org/Mesh.zip"/></item></channel></rss>')
            feed.write_text(xml)
            check(root)
            for old, new in [("1.2.3", "1.2.4"), ("Mesh.zip", "Old.zip")]:
                with self.subTest(field=old), self.assertRaises(ValueError):
                    feed.write_text(xml.replace(old, new))
                    check(root)
