#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill="$root/.agents/skills/genmedia/SKILL.md"
metadata="$root/.agents/skills/genmedia/agents/openai.yaml"

test -f "$skill"
test -f "$metadata"

python3 - "$skill" <<'PY'
from pathlib import Path
import re
import sys

path = Path(sys.argv[1])
text = path.read_text()

if not text.startswith("---\n"):
    raise SystemExit("SKILL.md must start with YAML frontmatter")

match = re.match(r"^---\n(.*?)\n---\n", text, re.S)
if not match:
    raise SystemExit("SKILL.md frontmatter is not closed")

frontmatter = match.group(1)
for field in ("name:", "description:"):
    if field not in frontmatter:
        raise SystemExit(f"missing required frontmatter field: {field}")

if "name: genmedia" not in frontmatter:
    raise SystemExit("skill name must be genmedia")

print("genmedia skill files look valid")
PY
