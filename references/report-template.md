# Report template — MOAT-ASSESSMENT-YYYY-MM-DD.md

Use this structure exactly. Section numbers stay fixed so that successive assessments of the same repo can be diffed. Replace the bracketed guidance; keep the headings.

```markdown
# Moat assessment — [App name] — [DD Month YYYY]

*Frame: Rob Walling's eight SaaS moats (MicroConf 2026; SFTROU ep. 855) plus two additions, someone can be held to account and the incumbent cannot follow you (Helmer's counter-positioning). Run against [repo path / commit hash] on [date]. Every citation is file:line or a dated external fact. Prior assessment: [link or "none"]. This file is an assessment, not a decision record: nothing here is ruled until the owner adopts it.*

*Scope note.* [One or two sentences, only when needed: the mode or tier scored and which mode most users start in; or that the app is an internal operating tool and "customer" has been mapped to the business it serves; or that the product has stages and user types but no tiers, so the ten are scored once; or that the target is a public website and the assessment is outside-in, with evidence cited as URL and fetch date and a marketing claim counted as a claim, not evidence. Omit the line if none applies.]

## Executive summary

[One paragraph, six to eight sentences, for a reader who has never seen the frame: no moat numbers, no verdict vocabulary without translation. In order: what the product is and for whom; the copyability concession in plain words; the score with its band and what that band means for this product; what is real today, in plain words; the single point that would change the picture most; the one thing to stop saying; the potential score with its band and what it takes to get there. If a moat is declined, one clause says the ceiling is lower by choice. This is the paragraph the owner can read aloud, and it is also what the chat summary leads with.]

## 0 · Verdict in six lines

[Six numbered sentences, then one unnumbered "Net:" sentence, then the moat-score summary line copied from §10. Line 1: the copyability concession. Line 2: how many of the ten are held / in design / partial / absent / declined. Line 3: the single external dependency most moats route through, if there is one. Line 4: the worst dead-moat claim found in the repo's own words. Line 5: the highest-value fortify move. Line 6: the highest-value establish move. Then one "Net:" sentence.]

## 1 · Copyability — the paragraph to say first

[One paragraph the owner can say aloud when asked "how easy is this to copy?". It opens by conceding the software, then lists the things around the software that are hard to copy, then says plainly how many of those exist today and what buys the rest. If the product has modes or tiers, the paragraph says which mode it describes.]

## 2 · The ten, scored

| # | Moat | Verdict | Where it lives (file:line) | What makes it real / why absent |
|---|---|---|---|---|
| 1 | Buyers know and trust you | | | |
| 2 | You're the system of record | | | |
| 3 | You're allowed to act | | | |
| 4 | Customers don't check your work | | | |
| 5 | Someone official already said yes | | | |
| 6 | Everyone's already in it | | | |
| 7 | Every customer makes you smarter | | | |
| 8 | It's hard to keep running | | | |
| 9 | Someone can be held to account | | | |
| 10 | The incumbent cannot follow you | | | |

[If the product has modes/tiers/editions, add a second table or a per-row note: which moats each mode holds.]

## 3 · Dead-moat language in the repo's own words

| File:line | As written | What it actually is | Re-label |
|---|---|---|---|
[One row per hit worth fixing. Include outward-facing material (pitch, README, marketing copy, emails) before internal docs. "None found" is a valid section body.]

## 4 · The ten attacks, one sentence each

**Supply.** (1) vibe-code: … (2) competitor parity: … (3) open source: … (4) platform ships it: … (5) agencies: … (6) models absorb it: …
**Demand.** (7) customers stop existing: … (8) per-seat collapse: … (9) served role vanishes: … (10) workflow step obsolete: …

[An attack with no honest answer is written as "no answer today" and becomes a recommendation in §5 or §6.]

## 5 · Fortify — moats held or partial

| # | Moat | Recommendation | What it changes in the product/ops | Evidence that would show it worked | Effort | Depends on | Verdict after |
|---|---|---|---|---|---|---|---|
[One row per recommendation, ordered by value. "Verdict after" is the verdict the moat holds once this row is implemented as written (e.g. PARTIAL → HELD), or "unchanged" when the row removes a risk without moving the verdict. Where several rows touch one moat, §10 uses the verdict reached when all of them are done together, which is usually the furthest any single row reaches; rows do not add up. Effort bands: days / weeks / quarter / business action (not code). A recommendation that rests on a feature alone is re-checked against the dead list before it is written.]

## 6 · Establish — moats absent

| # | Moat | Recommendation | Functionality or arrangement to introduce | Lawful/honest variant if the full moat is out of reach | Effort | Depends on | Verdict after |
|---|---|---|---|---|---|---|---|
[Same discipline, same "Verdict after" column; a DECLINED row's verdict after is DECLINED. Where the verdict is DECLINED by doctrine, the row says so and gives the variant held instead, with no build recommendation.]

## 7 · Offence — sell the outcome

[Vollset's half of the frame, five short parts. **Ladder:** the product's rung today (dashboard / assistant / worker / compounding worker), the rung reachable, and whether a declined moat 3 caps it by choice, with what the doctrine costs. **First worker job:** one candidate (the product can act or nearly can; the outcome shows in its own data; no platform it sits on sees it), with the five tests marked pass / fail / needs building, and the outcomes-logging move if tests 2 or 3 fail. **10x question:** at the real price, what would the same customer happily pay ten times for; the answer is usually an outcome. **Agents:** serve or block; whether agents can find and reach the product (MCP server, API, agent-readable pages) and whether that is charged; the two-track finding note. **Pricing:** where the packaging sells a tool and could sell an outcome, and any collision with a promise already made, left as a founder decision. The receptionist warning applies: a labour move without the learning loop is a feature.]

## 8 · Single points and sequencing

[Which external facts (a legal answer, a first signed partner, a certification) most moats hang on; the order in which the recommendations unlock each other; what is cheap now and impossible later.]

## 9 · Delta against the prior assessment

[Only if a prior assessment exists: the prior score and this one, what moved, what was recommended and done, what was recommended and not done. Otherwise "First assessment."]

## 10 · Moat score

[Paste the output of `scripts/moat-score.py` here unedited: the per-moat table, the summary line, the **Reading** line (band now, band at potential, the ceiling note, and the reminder that no score means uncopyable), and the JSON line in a fenced block. Then two or three sentences: which recommendations carry most of the gap between now and potential; what part of the ceiling no recommendation reaches and why (usually moat 6 as a destination moat, or a moat that waits on an external answer); and the one thing that would move the score most. Scale: HELD 3 · HELD in design 2 · PARTIAL 1 · ABSENT 0 · DECLINED 0; equal weights; ceiling = 30 − 3 × declined. The score tracks one product over time; it is not a comparison between products and not an investor figure. Then one sentence through the buyer's eye: which of the five things acquirers price (hardware coupling, two-sided network, communication graph, closed-loop data, operational embed and switching costs) a buyer would see in this product, including any the founder's frame tells them not to rely on.]

```json
{"label": "...", "score": 0, "potential": 0, "ceiling": 30, "prior": null, "declined": [], "moats": {...}}
```

## Glossary

[Every acronym and coined term used above, one line each, in the order first used. Pull definitions from the repo's own glossary or nomenclature file when there is one. For the moats themselves, use the one-line meanings from `references/glossary.md` so that a reader who has not met the frame can follow the verdict table.]
```

## Chat summary, after the file is written

Give the owner, in the conversation:

1. The executive summary, verbatim, then the six-line verdict (§0).
2. The moat-score summary line and the Reading line (§10): now · potential · ceiling · delta, and the bands in words.
3. The scored table (§2) with verdicts only, one line per moat, all ten.
4. **One** recommendation: the highest-value row from §5 or §6, with its evidence and effort. Then stop and wait for the owner's ruling before presenting the next. Owners rule faster on one item than on a list, and a ruling on the first often changes the second.
5. The path of the report file, in full.
