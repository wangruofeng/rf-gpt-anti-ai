import re
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path


class CaseLibrary(unittest.TestCase):
    def test_bilingual_pairs(self):
        ref = Path(__file__).resolve().parents[1] / "skills/rf-gpt-anti-ai/references"
        ids = [f"{n:02d}" for n in range(1, 16)]
        for filename in ("cases.md", "cases.en.md"):
            text = (ref / filename).read_text()
            self.assertEqual(re.findall(r"^## (\d+) ·", text, re.M), ids)
            self.assertEqual(re.findall(r"\(images/(\d+).svg\)", text), ids)
        self.assertEqual(sorted(x.stem for x in (ref / "images").glob("*.svg")), ids)
        for case in ids:
            root = ET.parse(ref / "images" / (case + ".svg")).getroot()
            self.assertTrue(root.findtext("{*}title"))
            self.assertTrue(root.findtext("{*}desc"))
