#!/usr/bin/env python3
"""Fails if licensed Bible text or module files are in the tree.

 - module files: anything under a sword/ or mods.d/ folder, or with a SWORD data extension
 - licensed text: every 5-word window of the text (lower-case, letters and digits only) is hashed
   and compared with banned-ngrams.sha256, which holds hashes only (no text) of ESV and NIV sample verses (minus windows shared with the public-domain KJV).
Only this folder (step-api-tests) is scanned by default; Step's own older files are out of scope.
Usage: check-copyright.py [root]
"""
import hashlib, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else HERE
N = 5
BAD_EXT = {".bzs", ".bzv", ".bzz", ".czs", ".czv", ".vss", ".cdata"}
SKIP_DIRS = {".git", "node_modules", "target", ".idea"}
hashes = set(l.split()[0] for l in open(os.path.join(HERE, "banned-ngrams.sha256")) if l.strip() and not l.startswith("#"))


def windows(text):
    words = re.findall(r"[a-z0-9]+", text.lower())
    for i in range(len(words) - N + 1):
        yield hashlib.sha256(" ".join(words[i:i + N]).encode()).hexdigest()


problems = []
for d, dirs, files in os.walk(ROOT):
    dirs[:] = [x for x in dirs if x not in SKIP_DIRS]
    rel = os.path.relpath(d, ROOT)
    parts = set(rel.split(os.sep))
    for f in files:
        p = os.path.join(d, f)
        r = os.path.relpath(p, ROOT)
        if f == "banned-ngrams.sha256":
            continue
        if "sword" in parts or "mods.d" in parts or os.path.splitext(f)[1].lower() in BAD_EXT:
            problems.append(f"module file: {r}")
            continue
        try:
            data = open(p, "rb").read()
        except OSError:
            continue
        if b"\0" in data[:4096] or len(data) > 20_000_000:
            continue
        text = data.decode("utf-8", "ignore")
        for h in windows(text):
            if h in hashes:
                problems.append(f"licensed text (ESV/NIV) found in {r}")
                break
if problems:
    print("Copyright check FAILED:")
    for p in problems: print("  " + p)
    sys.exit(1)
print("Copyright check passed: no module files and no known ESV/NIV text.")
