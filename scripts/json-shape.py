#!/usr/bin/env python3 -I
"""json-shape.py — summarise the shape of a large JSON or JSONL file without
printing its contents, redacting anything that looks like a secret.

Usage: python3 -I json-shape.py <file> [--depth N] [--sample K]

Prints, per key path: the value type(s), how many times the path occurs, array
lengths, and up to K sample scalar values (default 3). Keys whose name matches
secret|token|password|passwd|auth|header|cookie|apikey|api_key|credential|private
are reported by type only, never by value. Use it on tenant profiles, config
bundles and exported datasets during discovery; a 130 KB profile becomes a
one-screen inventory of connectors, modes and counts, which is what the moat
scoring needs, and no secret reaches the transcript.
"""
import sys, json, re
from collections import defaultdict

SECRET = re.compile(r"secret|token|passw|auth|header|cookie|api[-_]?key|credential|private|bearer", re.I)

def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        print(__doc__); sys.exit(1)
    depth = int(sys.argv[sys.argv.index("--depth") + 1]) if "--depth" in sys.argv else 6
    sample = int(sys.argv[sys.argv.index("--sample") + 1]) if "--sample" in sys.argv else 3
    path = args[0]
    text = open(path, encoding="utf-8", errors="replace").read()
    try:
        data = json.loads(text)
    except json.JSONDecodeError:
        data = [json.loads(l) for l in text.splitlines() if l.strip()]
    stats = defaultdict(lambda: {"types": set(), "n": 0, "lens": [], "samples": []})

    def walk(node, p, d):
        s = stats[p or "$"]
        s["n"] += 1
        t = type(node).__name__
        s["types"].add(t)
        last = p.rsplit(".", 1)[-1].rstrip("[]")
        redact = bool(SECRET.search(last))
        if isinstance(node, dict):
            if d >= depth: return
            for k, v in node.items():
                walk(v, f"{p}.{k}" if p else k, d + 1)
        elif isinstance(node, list):
            s["lens"].append(len(node))
            if d >= depth: return
            for v in node[:200]:
                walk(v, f"{p}[]", d + 1)
        else:
            if redact:
                s["samples"] = ["<redacted>"]
            elif len(s["samples"]) < sample and node not in s["samples"]:
                v = node if not isinstance(node, str) else (node[:60] + "…" if len(node) > 60 else node)
                s["samples"].append(v)

    walk(data, "", 0)
    print(f"{path}: {len(text):,} bytes, {len(stats)} distinct key paths\n")
    for p in sorted(stats):
        s = stats[p]
        lens = f" len {min(s['lens'])}–{max(s['lens'])}" if s["lens"] else ""
        samp = f"  e.g. {s['samples']}" if s["samples"] else ""
        print(f"{p:60.60} {','.join(sorted(s['types'])):14} ×{s['n']}{lens}{samp}")

if __name__ == "__main__":
    main()
