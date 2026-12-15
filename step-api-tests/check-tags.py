#!/usr/bin/env python3
"""Fails when a test or snapshot page names a module that is not in its `requires-modules` tag.

The four modules every CI server has (KJV, OSHB, LXX_th, THOT) need no tag. Hidden dependencies (an assertion on the
module list, for example) cannot be found here and are tagged by hand.
Usage: python3 check-tags.py
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
FREE = {"KJV", "OSHB", "LXX_th", "THOT"}
MODULES = ["abpen_sb", "CPDV", "ESV_th", "NIV", "NIVUK", "abpgk_sb", "SBLG_th", "ChiUn", "ChiUns", "FreSeg21", "SpaRV1909", "Abbott", "TSK"]


def named(line):
    found = {m for m in MODULES if re.search(r"(?<![A-Za-z0-9_])" + re.escape(m) + r"(?![A-Za-z0-9_])", line, re.I)}
    if re.search(r"(?<![A-Za-z0-9_])ESV(?![A-Za-z0-9_])", line):
        found.add("ESV_th")
    return found - FREE


problems = []
for f in sorted((HERE / "hurl").glob("*/*.hurl")):
    text = f.read_text()
    m = re.search(r"^# *requires-modules: *(.*)$", "\n".join(text.splitlines()[:5]), re.M)
    tag = {x.strip() for x in m.group(1).split(",")} if m else set()
    for line in text.splitlines():
        if re.match(r"^(GET|POST) ", line):
            missing = named(line) - tag
            if missing:
                problems.append(f"{f.relative_to(HERE)}: '{line[:80]}' needs {sorted(missing)}")
for line in (HERE / "snapshots" / "pages.tsv").read_text().splitlines():
    if line.strip() and not line.startswith("#"):
        c = line.split("\t")
        tag = set(c[2].split(",")) if len(c) > 2 and c[2] else set()
        missing = named(c[1]) - tag
        if missing:
            problems.append(f"pages.tsv {c[0]}: needs {sorted(missing)}")
if problems:
    print("\n".join(problems))
    sys.exit(1)
print("Tag check passed: every request and page names only modules it requires or the four free ones.")
