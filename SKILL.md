---
name: moat-assessment
description: "Ten-point defensibility assessment of an app or repo: Rob Walling's eight SaaS moats that survive AI (trusted buyers · system of record · allowed to act · customers don't check your work · someone official said yes · everyone's already in it · every customer makes you smarter · hard to keep running) plus two that complete the frame (someone can be held to account · the incumbent cannot follow you). Scores each moat HELD / PARTIAL / ABSENT / DECLINED with file:line evidence, re-labels dead-moat language (features, clever code, integrations, switching costs, first-mover), answers Walling's ten attacks, and recommends how to FORTIFY moats that exist and what functionality or arrangement would ESTABLISH moats that are missing. Use whenever the user asks about moats, defensibility, 'how easy is this to copy', competitive advantage, investor-readiness of the product thesis, or runs /moat-assessment or /moats — in any repo, code-only or strategy corpus."
trigger: /moat-assessment
---

# /moat-assessment

Run the ten-moat test on the app in the current repo (or a path the user names) and write a dated report that scores each moat, strikes dead-moat language, answers the ten attacks, and recommends fortify and establish moves.

```
/moat-assessment                      # assess the current repo, write MOAT-ASSESSMENT-<date>.md at repo root
/moat-assessment <path>               # assess a different repo or sub-app
/moat-assessment https://example.com  # assess a product from its public website (outside-in; see "Public-surface targets")
/moat-assessment --out docs/moats.md  # choose where the report goes
/moat-assessment --mode PX            # score one mode/tier/edition only (multi-mode products)
/moat-assessment --delta              # emphasise what changed since the prior assessment in the repo
```

Every report ends with a **moat score**: points now, points if the recommendations are implemented, and the ceiling the product's doctrine allows, so the number can be tracked from one assessment to the next.

## Why this frame

AI has made software cheap to reproduce, so a defence that rests on the software itself (features, code, integrations, switching costs) is gone. What survives sits around the software. The owner is going to be asked "how easy is this to copy?" by the first investor or partner they meet, and the only credible answer concedes the software first and then names what is hard. This skill produces that answer with evidence, and tells the owner what to build or arrange next so that more of it is true.

Read `references/ten-moats.md` before scoring. `references/glossary.md` explains each moat and the frame's words in plain terms; point the owner at it (or quote from it) when they ask what a moat or a score means, and draw the report's own glossary entries for the moats from it. It holds the definitions, what counts as repo evidence for each moat, the fortify and establish moves, the dead list, the ten attacks and the verdict vocabulary. Do not score from memory of the moat names alone; the traps section under each moat is where assessments go wrong.

## Workflow

### 1. Establish the prior

Look for an existing defensibility frame before writing anything:

- a previous `MOAT-ASSESSMENT-*.md`;
- a strategy document with a moat, defensibility or competitor section, or a "Differentiation", "Why us", "Competitive advantage" or "USP" list: that list **is** the prior frame, so re-label each of its items in §3 and record the re-read in §9;
- a glossary or nomenclature file (use its terms and capitalisation throughout);
- a `CLAUDE.md` or `CORPUS-MAP.md` that says how documents in this repo are written.

When a prior exists, the assessment is a **re-read**, not a restart. When there is no glossary file, the repo's `CLAUDE.md`, README and `types` file supply the terms; use their bolded or exported names and capitalisation. Keep the prior's verdicts where the evidence still holds, record a delta where it moved, and never silently contradict a decision the owner has already recorded (a declined moat stays declined unless there are new facts).

### 2. Discover the app

Find out what the app actually is and does from the artefacts, not from its own description of itself. The reference file lists per-moat evidence; the short version:

| Moat | Look for |
|---|---|
| 1 trusted buyers | partner, advisor, referral or practitioner roles; multi-party onboarding; channel pricing |
| 2 system of record | data the app originates (decisions, relationships, procedures); durable public IDs; downstream consumers |
| 3 allowed to act | payments, filings, signatures, outbound actions with legal weight; or an explicit never-act doctrine |
| 4 don't check your work | compiled outputs consumed downstream; provenance stamps; signed/watermarked artefacts |
| 5 official yes | compliance artefacts, accreditation flows, licence checks, open standards, professional bodies |
| 6 everyone's in it | invites, grants, shared workspaces, per-account webs of participants |
| 7 learning loop | telemetry, aggregate catalogues, per-customer adaptation, privacy boundary on what is learned |
| 8 hard to keep running | schedulers, watchers, drift detection, rotation, retention, renewals, multi-platform upkeep, ops cost lines |
| 9 held to account | insurance and indemnity cost lines; terms that promise a remedy rather than exclude one; escrow, bond or continuity counterparties; countersigned outputs; a licensed person in the flow |
| 10 incumbent cannot follow | a competitor section naming the obvious attacker and what it would give up; doctrine or pricing the incumbent's model forbids; dated evidence the incumbent declined the move |

For a code-only repo, read the schema or models, the route or API surface, the auth and roles model, background jobs and infra config, and the README or marketing copy. For a strategy corpus, read the architecture and strategy documents and the financial model's cost lines (moat 8 is only real if it is costed). Use the Explore agent for a large repo and ask it to return file:line citations; do not let it conclude verdicts.

Where the product has modes, tiers or editions, discover which mode most users start in. A moat held only by the premium or professional mode is not a product moat. Stages and user types inside one product are not tiers; score once and say so in the scope note. When the repo is an internal operating tool rather than a sold product, map "customer" to the business it serves (the reference explains how) and say so in the scope note.

**Check that the operation runs, not just that it exists.** Moat 8 is decided by evidence outside the code: logs, heartbeats, loaded agents, crontabs, the hosting platform's run history, and the dates in them. Run the bundled probe and read its output before scoring moat 8:

```bash
~/.claude/skills/moat-assessment/scripts/ops-liveness.sh <repo-root>
```

It prints the repo inventory, every scheduler or worker definition, anything on this machine that points at the repo, the age and date span of each log file, and declared types that have no model file. A scheduler that has logged "skipped" or nothing for weeks makes moat 8 PARTIAL, and the report says since when.

For large JSON configs, tenant profiles or exports, do not read them raw. Summarise their shape with secrets redacted:

```bash
python3 -I ~/.claude/skills/moat-assessment/scripts/json-shape.py <file> --depth 4
```

### 2b. Public-surface targets (a URL instead of a repo)

When the target is a website, the assessment is **outside-in**: the evidence is what the company shows the world, and a claim on a marketing page is a claim, not evidence, unless it is checkable (a certificate in a registry, a marketplace listing, a status-page history, a signed partner named on both sides). Say so in the scope note, and expect more "no evidence on the public surface; what would settle it is X" verdicts than in a repo.

Fetch the standard pages first and keep the dates:

```bash
~/.claude/skills/moat-assessment/scripts/fetch-site.sh https://example.com <scratch-dir>   # pages + MANIFEST.tsv
~/.claude/skills/moat-assessment/scripts/dead-moat-sweep.sh <scratch-dir>                  # same sweep, on the fetched pages
```

If the machine has no outbound network, fetch the same list of paths with the host's web-fetch tool and record each fetch date by hand. Cite evidence as `URL (fetched YYYY-MM-DD)` with the quoted phrase. Where to look, per moat, on a public surface:

| Moat | Look for on the site |
|---|---|
| 1 trusted buyers | partner, reseller, affiliate or "for accountants/agencies/advisors" pages; marketplace listings; named channel partners |
| 2 system of record | API docs that show the product issues its own durable IDs; export formats others consume; "source of truth" language backed by downstream integrations that read from it |
| 3 allowed to act | payments, payouts, filings, signatures, dispatch; licences or registrations listed; or an explicit "never acts" promise |
| 4 don't check your work | outputs handed to regulators, auditors or customers' customers; accuracy guarantees; audit or attestation pages |
| 5 official yes | trust or security page with SOC 2 / ISO / HIPAA / PCI and a verifiable registry entry; accreditations; marketplace certification tiers |
| 6 everyone's in it | team/workspace invites, shared objects across companies, directories, user or customer counts with dates, community size |
| 7 learning loop | "learns from", benchmarks across customers, data products, and the privacy policy's clause on aggregate use or model training |
| 8 hard to keep running | status page with uptime history, changelog cadence, SLA terms, operations roles in careers, breadth of platforms kept current |
| 9 held to account | terms: liability cap, indemnity, SLA credits, warranty; insurance mentioned; a named legal entity and jurisdiction |
| 10 incumbent cannot follow | comparison pages that name the incumbent and the structural reason; a pricing model the incumbent's forbids; public positioning the incumbent has contradicted |

Operation evidence (moat 8) for a site comes from the status page's history, dated changelog and blog entries, app-store release dates, and job postings, in place of `ops-liveness.sh`. Default report location is the current directory as `MOAT-ASSESSMENT-<host>-YYYY-MM-DD.md`, because there is no repo root to write to; `--out` overrides.

### 3. Sweep for dead-moat language

Run the bundled sweep:

```bash
~/.claude/skills/moat-assessment/scripts/dead-moat-sweep.sh <repo-root>        # docs and copy
~/.claude/skills/moat-assessment/scripts/dead-moat-sweep.sh <repo-root> --all  # also source comments
```

In a git repo the sweep searches tracked and untracked-but-not-ignored files only, so build output and runtime data never appear; outside git it walks the tree with a fixed exclusion list. Five classes: dead-list words, head-start language, posture words, incumbent-roadmap guesses (moat 10's trap: a defence that rests on what a competitor is unlikely to do rather than on what it cannot do without cost to itself), and every use of the word moat. Every hit is a sentence an informed investor would stop on. For each one worth fixing, record file:line, the words as written, what the claim really is (which real moat it belongs to, or a head start), and the re-label. Outward-facing material (pitch, README, site copy, emails, briefs) comes before internal documents. Do not edit the files; the report proposes, the owner rules.

### 4. Score the ten

Fill the §2 table using the verdict vocabulary from the reference (HELD · HELD in design · PARTIAL · ABSENT · DECLINED by doctrine). Rules that matter most:

- Evidence is a file and line, a schema field, a route, an infra resource or a dated external fact. The product's own claim about itself is not evidence.
- Concede copyability first. If a moat rests on a feature or the cleverness of the build, re-score it to the moat the feature actually serves, or strike it.
- Say what makes a design-stage moat real (a signed partner, a certificate, a legal answer, a running operation) and whether that thing exists today.
- Name the single external dependency that several moats route through, if there is one. Three of ten hanging on one unanswered question is the most useful sentence in the report.
- Do not conclude from absence of evidence that the business lacks the moat; write "no evidence in the repo" and name what would settle it.
- A DECLINED verdict is legitimate and is not a gap. Record the grounds and the honest variant held instead, and mark it closed to re-opening without new facts.

### 5. Answer the ten attacks

One sentence each, supply then demand, in the reference's numbering. An attack without an honest answer is written as "no answer today" and becomes a recommendation.

### 6. Recommend: fortify and establish

This is the part the owner acts on, so it gets the most care.

**Fortify** (moats HELD or PARTIAL): what change to the product or the operation makes the moat stronger, wider or more real, with the evidence that would show it worked. Prefer moves that convert a design-stage moat into a real one (the first signed firm, the first issued identifier) over moves that add scope.

**Establish** (moats ABSENT): what functionality or business arrangement would create the moat, or the lawful or honest variant if the full moat is out of reach. Where the answer is "do not chase this" (a destination moat, or one declined by doctrine), say so and give the variant instead of inventing a feature.

Every recommendation row states the **verdict the moat would hold after** it is implemented as written (for example PARTIAL to HELD). That column is what the score's "potential" is computed from, so it is a judgement to make per row, not a default: a recommendation that cannot move a verdict is still worth writing if it removes a risk, but it adds no points and the row says so.

For every recommendation, before writing it, ask the dead-list question: *if we did this, would the defence still rest on a feature?* If yes, it is not a moat recommendation; either re-aim it at the moat it serves or drop it. Each row carries an effort band (days / weeks / quarter / business action, not code) and its dependency. Order by value, not by moat number.

Then the offence section, which follows Vollset's half of the frame (reference §5): the three options (move faster, charge the agents, move into labour markets); the product's rung on the AI worker ladder (dashboard → assistant → worker → compounding worker), the rung reachable, and whether a declined moat 3 caps it by choice; one candidate first worker job run through the five tests, with the outcomes-logging move if tests 2 or 3 fail; the 10x question at the product's real price; and the two-track finding note for agents. A §7 that says "become the worker" without naming the learning loop is a feature recommendation; the receptionist warning applies.

### 7. Score

Compute the moat score with the bundled script; never add the points by hand.

```bash
python3 -I ~/.claude/skills/moat-assessment/scripts/moat-score.py \
  1:ABSENT..PARTIAL 2:PARTIAL..HELD 3:DECLINED 4:PARTIAL..HELD \
  5:ABSENT..DESIGN 6:ABSENT 7:PARTIAL..HELD 8:PARTIAL..HELD \
  9:ABSENT..PARTIAL 10:DESIGN \
  --label "<App> <date>" --prior <previous score, if any> --json
```

One argument per moat, `N:NOW..AFTER`, where AFTER is the verdict the moat holds once **all** of its §5/§6 rows are implemented together, not the sum of rows scored separately; omit `..AFTER` when no recommendation touches it. Two defaults, so that scores are comparable across repos:
  (a) **first signed X is HELD when the thing is real and in a third party's hands** (a signed partner holding something of the customer's, a legal document quoting your identifier, a certificate issued, an insurance policy in force, an operation that has run for weeks), thin but real; write "HELD (n=1)" in the table; and
  (b) **an arrangement with nothing yet flowing through it is PARTIAL** (a signed referral partner who has referred nobody, a membership that gates nothing yet); a doctrine sentence or a "seed, do not claim" row leaves the verdict unchanged and earns nothing, and its row says so. The scale is HELD 3 · HELD in design 2 · PARTIAL 1 · ABSENT 0 · DECLINED 0, equal weights, out of 30. The script prints:
  (a) the per-moat table (now, points, after, points);
  (b) the summary line: score now, potential, ceiling, and the delta against the prior;
  (c) the **Reading** line: the band the score falls in (Build 0–5 · Designed 6–11 · Emerging 12–17 · Established 18–23 · Entrenched 24–30), the band the potential reaches, and the ceiling note; and
  (d) with `--json`, one machine-readable line for tracking.

The bands are the human translation of the number and the reference explains each. Read them against the ceiling, not against 30. No score means uncopyable: the frame concedes the software first, and the number says how much of what surrounds it is real.

The **ceiling** is 30 minus 3 for every moat declined by doctrine. It makes the declined line visible as a choice rather than a failure, and it stops the potential score from quietly assuming the doctrine will be reversed (the script refuses an AFTER verdict on a DECLINED moat). Paste the table, the summary line and the JSON line into §10 of the report, and repeat the summary line under §0.

Say what the number is for: it is a tracking metric for the owner across assessments, with equal weights on purpose so that the per-moat table beside it, not a weighting, carries the judgement. It is not a comparison between products and not an investor-facing figure.

### 8. Write the report and present one finding

Write the file using `references/report-template.md` exactly. Open with the **executive summary**: one paragraph for a reader who has never seen the frame, with no moat numbers and no verdict vocabulary, that says what the product is, concedes copyability, gives the score in its band and what that means, names what is real, names the single point, names the thing to stop saying, and gives the potential in its band. Default location is `MOAT-ASSESSMENT-YYYY-MM-DD.md` at the repo root (`--out` overrides). Include a glossary of every acronym and coined term, drawn from the repo's own glossary when it has one.

In chat, give the executive summary first, then the six-line verdict, the moat-score summary and Reading lines, the ten verdicts as one line each, and **one** recommendation (the highest-value row), then stop and wait for the owner's ruling before presenting the next. Owners rule faster on one item than on a list, and the first ruling often changes the second. Do not apply any recommendation to the repo's files until the owner says so.

## Conventions

- Keep the report an assessment, not a decision record: say so in its banner. Nothing is ruled until the owner adopts it.
- Cite file:line for every claim about the repo. For external facts, give the date.
- Follow the repo's glossary for terms and capitalisation. Expand every acronym on first use and in the glossary.
- When an enumeration has lettered or numbered items, put each on its own indented line with the lead-in ending in a colon.
- "Moat" is Walling's word; do not coin new terms for the frame. Moats 9 and 10 are the skill's additions (9 develops Walling's liability note; 10 is Helmer's counter-positioning) and reports say so in the banner rather than attributing them to Walling.
- Every moat definition is product-neutral. Write the reference and the skill for any app; examples from one repo belong in that repo's report, not in the frame.

## Files

- `references/ten-moats.md` — the frame: definitions, evidence, fortify and establish moves per moat, dead list, ten attacks, offence, verdict rules. Read before scoring.
- `references/report-template.md` — the exact report structure and the chat-summary protocol.
- `references/glossary.md` — each of the ten moats in plain terms (meaning, the question it answers, why it survives), plus the frame's working words: verdicts, score, ceiling, bands, dead list, head start, the ten attacks.
- `scripts/dead-moat-sweep.sh` — grep sweep for dead-moat, head-start and posture language; git-aware.
- `scripts/fetch-site.sh` — pulls a public website's standard pages into a folder with a dated manifest, for URL targets; the sweep then runs on that folder.
- `scripts/ops-liveness.sh` — inventory, scheduler definitions, loaded agents and crontabs, log ages, types without models. Run before scoring moat 8.
- `scripts/json-shape.py` — shape summary of a large JSON/JSONL file with secret-looking keys redacted. Run with `python3 -I`.
- `scripts/moat-score.py` — the moat score: now, potential after recommendations, ceiling, delta against the prior. Run with `python3 -I`; the final step before writing the report.
