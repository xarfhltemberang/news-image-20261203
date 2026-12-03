#!/bin/bash
# Render index.html to entry.png (1024x1024) with headless Chromium.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
CHROME="$HOME/.cache/ms-playwright/chromium_headless_shell-1148/chrome-linux/headless_shell"
"$CHROME" --headless --disable-gpu --no-sandbox --hide-scrollbars \
  --force-device-scale-factor=1 --window-size=1024,1024 \
  --screenshot="$DIR/entry.png" "file://$DIR/index.html"
python3 - "$DIR/entry.png" <<'EOF'
import sys, struct, hashlib
p = sys.argv[1]
with open(p, 'rb') as f:
    data = f.read()
assert data[:8] == b'\x89PNG\r\n\x1a\n', 'not a PNG'
w, h = struct.unpack('>II', data[16:24])
print(f'{p}: {w}x{h}, {len(data)} bytes, sha256 {hashlib.sha256(data).hexdigest()}')
assert w <= 1024 and h <= 1024 and len(data) <= 1048576
EOF
