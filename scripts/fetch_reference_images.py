#!/usr/bin/env python3
"""Refresh reference-only imagery from References/sources.json.

Do not move the downloaded files into Assets/ or an app bundle.
"""
from __future__ import annotations

import json
from pathlib import Path
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]
manifest = json.loads((ROOT / "References" / "sources.json").read_text())

for item in manifest["sources"]:
    destination = ROOT / "References" / item["file"]
    destination.parent.mkdir(parents=True, exist_ok=True)
    request = Request(item["url"], headers={"User-Agent": "RetroUI reference fetcher/1.0"})
    with urlopen(request, timeout=30) as response:
        content_type = response.headers.get_content_type()
        if not content_type.startswith("image/"):
            raise RuntimeError(f"Expected image for {item['url']}, received {content_type}")
        destination.write_bytes(response.read())
    print(f"wrote {destination.relative_to(ROOT)}")
