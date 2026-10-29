#!/usr/bin/env python3 -I
"""moat-score.py — compute the moat score, the potential score and the ceiling.

Usage:
  moat-score.py 1:ABSENT..PARTIAL 2:PARTIAL..HELD 3:DECLINED 4:PARTIAL..HELD \\
                5:ABSENT..DESIGN 6:ABSENT 7:PARTIAL..HELD 8:PARTIAL..HELD \\
                9:ABSENT..PARTIAL 10:DESIGN [--prior 4] [--label "Acme 2026-10-28"] [--json]

One argument per moat, N:CURRENT[..AFTER] (two dots, not ">", which the shell
would read as a redirection). CURRENT and AFTER are verdicts:
  HELD      3 points   present and real today
  DESIGN    2 points   HELD in design: specified, not yet real
  PARTIAL   1 point    present but weak or dependent
  ABSENT    0 points
  DECLINED  0 points   declined by doctrine; its 3 points leave the ceiling

Score    = sum of current points, out of 30 (10 moats x 3).
Potential = sum of points after every recommendation in the report is implemented
           as written; a moat with no "..AFTER" keeps its current verdict.
Ceiling  = 30 minus 3 for each DECLINED moat: the most this product can score
           while holding its doctrine. Potential cannot exceed the ceiling.
--prior  = the previous assessment's score, to print the delta.
--prior-scale = the previous assessment's scale when it differs (e.g. 24 for a
           report written under the eight-moat frame); the delta is then left to
           the report's §9, because the two numbers are not on the same scale.
Weights are equal and deliberate: weighting invites argument and hides the
verdicts; the per-moat table beside the number is where judgement lives.
Prints a markdown table and a summary line; --json adds a machine-readable line.
"""
import sys, json

POINTS = {"HELD": 3, "DESIGN": 2, "PARTIAL": 1, "ABSENT": 0, "DECLINED": 0}
NAMES = {
    1: "Buyers know and trust you", 2: "You're the system of record",
    3: "You're allowed to act", 4: "Customers don't check your work",
    5: "Someone official already said yes", 6: "Everyone's already in it",
    7: "Every customer makes you smarter", 8: "It's hard to keep running",
    9: "Someone can be held to account", 10: "The incumbent cannot follow you",
}
TOTAL = 3 * len(NAMES)
LABEL = {"HELD": "HELD", "DESIGN": "HELD in design", "PARTIAL": "PARTIAL",
         "ABSENT": "ABSENT", "DECLINED": "DECLINED by doctrine"}
# Bands: what a score means in plain words. Read against the ceiling, not 30:
# a declined moat lowers the ceiling by choice, not by weakness.
BANDS = [
    (0, 5,  "Build",       "a build, not a business yet: everything of value is in the software, which is copyable"),
    (6, 11, "Designed",    "the defences are specified and almost none is real; one or two first signed things away from the next band"),
    (12, 17, "Emerging",   "several defences are real on a first instance; a funded copier could still match most of them"),
    (18, 23, "Established","most defences are real; copying the software no longer gets a competitor the business"),
    (24, 30, "Entrenched", "the defences compound; the software can still be copied, and copying it gains nothing"),
]
def band(score):
    for lo, hi, name, meaning in BANDS:
        if lo <= score <= hi: return name, meaning
    return "?", ""

def norm(v):
    v = v.strip().upper().replace("HELD IN DESIGN", "DESIGN").replace("HELD-IN-DESIGN", "DESIGN").replace("HELD_IN_DESIGN", "DESIGN")
    if v.startswith("DECLINED"): v = "DECLINED"
    if v not in POINTS:
        sys.exit(f"unknown verdict '{v}'; use HELD, DESIGN, PARTIAL, ABSENT or DECLINED")
    return v

def main():
    args = sys.argv[1:]
    prior = label = None; as_json = False; prior_scale = None
    moats = {}
    i = 0
    while i < len(args):
        a = args[i]
        if a == "--prior": prior = int(args[i + 1]); i += 2; continue
        if a == "--prior-scale": prior_scale = int(args[i + 1]); i += 2; continue
        if a == "--label": label = args[i + 1]; i += 2; continue
        if a == "--json": as_json = True; i += 1; continue
        if a in ("-h", "--help"): print(__doc__); return
        n, _, rest = a.partition(":")
        cur, _, after = rest.partition("..")
        n = int(n)
        cur = norm(cur); after = norm(after) if after else cur
        if cur == "DECLINED" and after != "DECLINED":
            sys.exit(f"moat {n}: a DECLINED moat cannot have an AFTER verdict; re-opening it is a ruling, not a recommendation")
        moats[n] = (cur, after)
        i += 1
    unknown = [n for n in moats if n not in NAMES]
    if unknown:
        sys.exit(f"unknown moat number(s) {unknown}; the frame has moats 1-{len(NAMES)}")
    missing = [n for n in NAMES if n not in moats]
    if missing:
        sys.exit(f"missing moats: {missing}; give all {len(NAMES)}")

    score = sum(POINTS[c] for c, _ in moats.values())
    potential = sum(POINTS[a] for _, a in moats.values())
    declined = [n for n, (c, _) in moats.items() if c == "DECLINED"]
    ceiling = TOTAL - 3 * len(declined)

    rows = ["| # | Moat | Now | Pts | After recommendations | Pts |", "|---|---|---|---|---|---|"]
    for n in NAMES:
        c, a = moats[n]
        after = LABEL[a] if a != c else "unchanged"
        rows.append(f"| {n} | {NAMES[n]} | {LABEL[c]} | {POINTS[c]} | {after} | {POINTS[a]} |")
    rows.append(f"| | **Total** | | **{score}** | | **{potential}** |")
    print("\n".join(rows))
    print()
    head = f"**Moat score{f' — {label}' if label else ''}:** {score}/{TOTAL} now · {potential}/{TOTAL} potential · ceiling {ceiling}/{TOTAL}"
    if declined:
        head += f" (moat{'s' if len(declined) > 1 else ''} {', '.join(map(str, declined))} declined by doctrine)"
    if prior is not None and prior_scale not in (None, TOTAL):
        head += f" · prior {prior}/{prior_scale} (scale changed from {prior_scale} to {TOTAL}; delta in §9)"
    elif prior is not None:
        d = score - prior
        head += f" · prior {prior}/{TOTAL} ({'+' if d >= 0 else ''}{d})"
    print(head + ".")
    gap = potential - score
    bn, bm = band(score); pn, pm = band(potential)
    reading = f"**Reading:** {score}/{TOTAL} is *{bn}*: {bm}."
    if pn != bn:
        reading += f" The recommendations reach *{pn}*: {pm}."
    else:
        reading += f" The recommendations stay inside *{pn}*."
    if ceiling < TOTAL:
        reading += f" Read both against the ceiling of {ceiling}, which the product set for itself by declining moat{'s' if len(declined)>1 else ''} {', '.join(map(str, declined))}."
    print(f"The recommendations, implemented as written, are worth {gap} point{'s' if gap != 1 else ''}; "
          f"{ceiling - potential} point{'s' if ceiling - potential != 1 else ''} of attainable ceiling remain unaddressed by any recommendation.")
    reading += " No score means uncopyable: the software is always copyable, and the number says how much of what surrounds it is real."
    print(reading)
    if as_json:
        print(json.dumps({"label": label, "scale": TOTAL, "score": score, "band": bn, "potential": potential, "potential_band": pn, "ceiling": ceiling,
                          "prior": prior, "prior_scale": prior_scale or TOTAL, "declined": declined,
                          "moats": {n: {"now": c, "after": a} for n, (c, a) in moats.items()}}))

if __name__ == "__main__":
    main()
