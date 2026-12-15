#!/usr/bin/env python3
"""Normalised page snapshots for the pages rendered on the server (JSP) and the /intl bundles.

  snapshot.py record  [-u URL]   fetch every page in pages.tsv and write baselines/<name>.txt
  snapshot.py compare [-u URL]   fetch, normalise and diff against baselines/; exit 1 on any difference
  --only PREFIX                  only the pages whose name starts with PREFIX
  --overlay DIR                  use DIR/<name>.txt instead of baselines/<name>.txt where it exists

Only the Python 3 standard library is used. Normalisation removes what changes between runs
(timings, session ids) and masks licensed text (ESV/NIV), so no baseline contains it.
"""
import argparse, difflib, json, os, re, sys, urllib.error, urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASELINES = HERE / "baselines"
LOCAL_BASELINES = HERE / "baselines-local"  # pages marked @mode, for a server started with -Dstep.jetty (local mode)
PUBLIC_DOMAIN = {"KJV", "CPDV", "SpaRV1909", "FreSeg21", "ChiUn", "ChiUns", "OSHB", "THOT", "abpen_sb", "abpgk_sb", "LXX_th", "SBLG_th", "Abbott", "TSK"}
MASK = "<!-- licensed text masked -->"


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *a, **k):
        return None


def fetch(base, path):
    opener = urllib.request.build_opener(NoRedirect)
    req = urllib.request.Request(base.rstrip("/") + path)
    try:
        r = opener.open(req, timeout=60)
        status, headers, body = r.status, r.headers, r.read()
    except urllib.error.HTTPError as e:
        status, headers, body = e.code, e.headers, e.read()
    head = "HTTP %d\n" % status
    if headers.get("Location"):
        head += "Location: %s\n" % re.sub(r"^https?://[^/]+", "", headers["Location"])
    if headers.get("Content-Type"):
        head += "Content-Type: %s\n" % headers["Content-Type"]
    return head + "\n" + body.decode("utf-8", "replace")


def pretty_model(m):
    try:
        i = m.index("{")
        obj = json.loads(m[i:].rstrip().rstrip(";"))
    except ValueError:
        return m
    for key in ("options", "selectedOptions"):  # letter order changes with every server start
        if isinstance(obj.get(key), str):
            obj[key] = "".join(sorted(obj[key]))
    if isinstance(obj.get("removedOptions"), list):
        obj["removedOptions"].sort(key=lambda o: o.get("option", ""))
    return m[:i] + json.dumps(obj, indent=1, ensure_ascii=False) + ";"


def rest_passage(text):
    """Passage JSON of /rest/bible/getBibleText: the HTML in "value" (XSLT output) is split one tag per line."""
    head, sep, body = text.partition("\n\n")
    if not body.startswith('{"') or '"value"' not in body:
        return None
    try:
        obj = json.loads(body)
    except ValueError:
        return None
    for key in ("time", "timeTookTotal"):
        if key in obj:
            obj[key] = 0
    for key in ("options", "selectedOptions"):  # letter order changes with every server start
        if isinstance(obj.get(key), str):
            obj[key] = "".join(sorted(obj[key]))
    if isinstance(obj.get("removedOptions"), list):
        obj["removedOptions"].sort(key=lambda o: o.get("option", ""))
    versions = {obj.get("masterVersion")} | set(filter(None, (obj.get("extraVersions") or "").split(",")))
    if not versions <= PUBLIC_DOMAIN:
        obj["value"] = MASK
    value = obj.pop("value")
    html = value.replace("><", ">\n<").split("\n")
    return head + "\n\n" + json.dumps(obj, indent=1, ensure_ascii=False, sort_keys=True) + "\nvalue:\n" + "\n".join(html) + "\n"


def normalise(text):
    text = text.replace("\r\n", "\n")
    passage = rest_passage(text)
    if passage is not None:
        return passage
    # values that change on every request
    text = re.sub(r'"(time|timeTook\w*)":\s*\d+', r'"\1":0', text)
    text = re.sub(r";jsessionid=[0-9A-Fa-f]+", ";jsessionid=ID", text, flags=re.I)
    # the application version is part of cache-busting file names and a meta tag; a version bump is not a page change
    text = re.sub(r"(?<=\.)\d+\.\d+\.\d+(?=\.(?:min\.)?(?:js|css)\b)", "VERSION", text)
    text = re.sub(r'(<meta name="step\.version" content=")[^"]*', r"\1VERSION", text)
    # the locale of the JVM (en_US or en, depending on the machine) shows up in the page
    text = re.sub(r'(step\.acceptLanguages = ")[^"]*', r"\1LOCALE", text)
    licensed = False
    m = re.search(r'"masterVersion":"([^"]+)"', text)
    if m and m.group(1) not in PUBLIC_DOMAIN and "passageContentHolder" in text:
        licensed = True
    out = []
    for line in text.split("\n"):
        line = line.rstrip()
        if licensed and "passageContentHolder" in line:
            line = MASK
        elif licensed and line.startswith("<title>"):
            line = re.sub(r"(\| STEP \| ).*(</title>)", r"\1" + "masked" + r"\2", line)
        elif line.startswith("window.tempModel = "):
            line = pretty_model(line)
        elif len(line) > 300 and line.startswith("<"):
            line = line.replace("><", ">\n<")  # one tag per line gives readable diffs
        out.append(line)
    return "\n".join(out).strip("\n") + "\n"


def installed_modules(base):
    body = fetch(base, "/rest/module/getAllModules").partition("\n\n")[2]
    try:
        skip = set(os.environ.get("STEP_TEST_NOT_INSTALLED", "").replace(",", " ").split())
        return {m["initials"] for m in json.loads(body) if m["initials"] not in skip}
    except (ValueError, TypeError, KeyError):
        return set()


def pages():
    rows = []
    for line in (HERE / "pages.tsv").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            cols = line.split("\t")
            rows.append((cols[0], cols[1], cols[2].split(",") if len(cols) > 2 and cols[2] else []))
    return rows


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mode", choices=["record", "compare"])
    ap.add_argument("-u", "--url", default="http://localhost:8989")
    ap.add_argument("--overlay", metavar="DIR",
                    help="folder (next to this script) of baselines that replace the ones in baselines/ for the same page; "
                         "'record' with --overlay writes only the pages that differ from baselines/")
    ap.add_argument("--only", metavar="PREFIX", help="only the pages whose name starts with PREFIX (e.g. commentary-)")
    args = ap.parse_args()
    BASELINES.mkdir(exist_ok=True)
    overlay = (HERE / args.overlay) if args.overlay else None
    if overlay and args.mode == "record":
        overlay.mkdir(exist_ok=True)
    failed = 0
    skipped = 0
    installed = None
    try:  # a server started with -Dstep.jetty (local mode) shows different menus; pages marked @mode have a baseline for each mode
        local_mode = 'step-local content="true"' in fetch(args.url, "/")
    except OSError as e:
        sys.exit("Cannot reach %s: %s" % (args.url, e))
    for name, path, requires in pages():
        if args.only and not name.startswith(args.only):
            continue
        mode_dependent = "@mode" in requires
        modules = [m for m in requires if not m.startswith("@")]
        if modules:
            if installed is None:
                installed = installed_modules(args.url)
            missing = [m for m in modules if m not in installed]
            if missing:
                print("SKIP %s (%s): needs %s" % (name, path, ", ".join(missing)))
                skipped += 1
                continue
        try:
            got = normalise(fetch(args.url, path))
        except OSError as e:
            sys.exit("Cannot reach %s: %s" % (args.url, e))
        f = BASELINES / (name + ".txt")
        if mode_dependent and local_mode:
            # a page whose menus depend on local mode has its own baseline for it
            LOCAL_BASELINES.mkdir(exist_ok=True)
            f = LOCAL_BASELINES / (name + ".txt")
            if args.mode == "compare" and not f.exists():
                print("SKIP %s (%s): server is in local mode and there is no baselines-local/%s.txt" % (name, path, name))
                skipped += 1
                continue
        elif local_mode and args.mode == "record" and not mode_dependent:
            continue  # recording on a local-mode server only adds the mode-dependent pages
        if overlay and args.mode == "record":
            if f.exists() and f.read_text(encoding="utf-8") == got:
                print("same     %-18s %s" % (name, path))
            else:
                (overlay / (name + ".txt")).write_text(got, encoding="utf-8")
                print("recorded %-18s %s (overlay)" % (name, path))
            continue
        if overlay and (overlay / (name + ".txt")).exists():
            f = overlay / (name + ".txt")
        if args.mode == "record":
            f.write_text(got, encoding="utf-8")
            print("recorded %-18s %s" % (name, path))
        elif not f.exists():
            print("FAIL %s (%s): no baseline, run 'record' first" % (name, path)); failed += 1
        else:
            want = f.read_text(encoding="utf-8")
            if want == got:
                print("PASS %s (%s)" % (name, path))
            else:
                failed += 1
                print("FAIL %s (%s)" % (name, path))
                diff = list(difflib.unified_diff(want.splitlines(), got.splitlines(), "baseline/" + name, "server/" + name, lineterm="", n=2))
                for d in diff[:60]:
                    print("    " + d)
                if len(diff) > 60:
                    print("    ... %d more diff lines" % (len(diff) - 60))
    if args.mode == "compare":
        print("%d of %d pages differ%s" % (failed, len([p for p in pages() if not args.only or p[0].startswith(args.only)]) - skipped, (" (%d skipped)" % skipped) if skipped else ""))
        sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
