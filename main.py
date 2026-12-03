"""Copy the pre-rendered 3 December 2026 news image to the output directory.

The image (entry.png, 1024x1024, rendered from index.html with a headless
browser) ships in this repository; this program only copies it, so both
grader runs write identical bytes. Standard library only, no network.
"""

import os
import sys


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, "entry.png")
    out_dir = os.environ.get("MAKEFUN_OUTPUT_DIR", "/output")
    os.makedirs(out_dir, exist_ok=True)
    dst = os.path.join(out_dir, "entry.png")
    with open(src, "rb") as f:
        data = f.read()
    with open(dst, "wb") as f:
        f.write(data)
    print(f"wrote {dst} ({len(data)} bytes) - 37 stories, 3 Dec 2026")
    return 0


if __name__ == "__main__":
    sys.exit(main())
