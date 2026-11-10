# moat-assessment

A Claude Code skill that answers the first question an investor or partner will ask about your product: **"how easy is this to copy?"**, and then tells you what to build or arrange so that the answer gets better.

It scores a product against ten moats that survive a world where software is cheap to copy: Rob Walling's eight SaaS moats, plus two that complete the frame. Every verdict is backed by evidence (a file and line in your repo, or a URL and fetch date on a public site), the report strikes language that claims features as moats, answers Walling's ten attacks, and ends with a **moat score** you can track from one assessment to the next.

```
/moats                                # assess the current repo
/moats <path>                         # another repo or sub-app
/moats https://example.com            # a product, from its public website (outside-in)
/moats --mode PX                      # one mode / tier / edition of a multi-mode product
/moats --out docs/moats.md            # choose where the report goes
```

## The ten moats

| # | Moat | The question it answers |
|---|---|---|
| 1 | Buyers know and trust you | When a buyer asks "who do you use?", does a trusted person say your name? |
| 2 | You're the system of record | If your product disappeared tonight, what would nobody be able to look up tomorrow? |
| 3 | You're allowed to act | What does your product do that a person would otherwise need a licence or authority to do? |
| 4 | Customers don't check your work | Where does the customer currently redo what your product produced, and why? |
| 5 | Someone official already said yes | Who gates your customer's own conduct, and have they said yes to you? |
| 6 | Everyone's already in it | How many other humans would have to re-enrol for one customer to leave? |
| 7 | Every customer makes you smarter | What do you know after a thousand customers that a rival cannot learn from your UI? |
| 8 | It's hard to keep running | What stops being true for the customer if you stop running? |
| 9 | Someone can be held to account | If the output is wrong and the customer loses money, who pays? |
| 10 | The incumbent cannot follow you | Name the attacker and finish "they cannot do this without giving up X." |

Moats 1 to 8 are Walling's, as presented at MicroConf Europe 2026 and in *Startups For the Rest of Us* episode 855. Moat 9 develops the liability note Walling places under moat 4. Moat 10 is Hamilton Helmer's counter-positioning. `references/glossary.md` explains each in plain terms.

## What a run produces

A dated report, `MOAT-ASSESSMENT-YYYY-MM-DD.md` at the repo root (or in the current directory for a website), with fixed section numbers so successive reports diff cleanly:

- an **executive summary** for a reader who has never met the frame;
- a six-line verdict and the **copyability paragraph** to say aloud, which concedes the software first;
- the ten moats scored **HELD · HELD in design · PARTIAL · ABSENT · DECLINED by doctrine**, each with evidence and what would make it real;
- dead-moat language found in your own documents, with a re-label for each;
- the ten attacks, one sentence each;
- **fortify** and **establish** recommendations, each with effort, dependency and the verdict it would reach;
- the **moat score**: now, potential if the recommendations are done, and the ceiling your own doctrine allows, with a plain-English band (Build · Designed · Emerging · Established · Entrenched).

In chat you get the executive summary, the verdicts, and **one** recommendation, then the skill waits for your ruling before the next. It never edits your files; the report proposes, you decide.

No score means uncopyable. Software is always copyable, and the frame starts by conceding that. The number says how much of what surrounds the software is real today.

## Install

Requires [Claude Code](https://claude.com/claude-code), `bash`, `python3`, and `curl` for website targets. `git` is optional (the sweep is faster and quieter in a git repo).

```bash
git clone https://github.com/in24-group/moat-assessment ~/.claude/skills/moat-assessment
```

Then add two lines to `~/.claude/CLAUDE.md` so the short trigger works:

```markdown
# moat-assessment
When the user types `/moat-assessment` or `/moats`, invoke the Skill tool with `skill: "moat-assessment"` before doing anything else.
```

For a single project instead of every project, clone into `<repo>/.claude/skills/moat-assessment` and add the lines to that repo's `CLAUDE.md`.

## Layout

```
SKILL.md                      the workflow Claude follows
references/ten-moats.md       the frame: definitions, evidence, fortify/establish moves, traps, dead list, attacks, verdicts, bands
references/glossary.md        every moat and every term in plain terms
references/report-template.md the report structure and the chat protocol
scripts/dead-moat-sweep.sh    greps a repo (or fetched site) for dead-moat, head-start, posture and incumbent-guess language
scripts/ops-liveness.sh       checks that operations run, not just exist (schedulers, agents, crontabs, logs); for moat 8
scripts/fetch-site.sh         pulls a public website's standard pages into a folder with a dated manifest
scripts/json-shape.py         summarises a large JSON file with secret-looking keys redacted
scripts/moat-score.py         the score, potential, ceiling, band and delta; run with python3 -I
evals/                        two test cases in the Claude Code skill-eval layout
```

## Principles the skill holds to

- **Concede copyability first.** A feature is never a moat. If a defence rests on one, the skill re-scores it to the moat the feature serves, or strikes it.
- **Evidence, not self-description.** A file and line, a schema field, a running scheduler, a signed contract, a dated external fact. "The README says we are defensible" is a claim.
- **A declined moat is a choice, not a gap.** It lowers the ceiling and stays closed unless there are new facts.
- **Re-read, don't restart.** If a repo already has a strategy document or a prior assessment, that is the prior; verdicts the owner has ruled on are not silently contradicted.
- **One recommendation at a time.** Owners rule faster on one item than on a list, and the first ruling often changes the second.
- **Product-neutral.** Nothing in the frame is specific to any one product. Examples from one assessment belong in that assessment's report.

## Running the evals

The two cases under `evals/` follow the Claude Code skill-eval layout (`prompt.md`, `case.yaml`, `graders/`). Replace the `<path-to-...>` placeholders in each `prompt.md` with repos of your own: one code-only, one with a strategy document. Each grader is a one-sentence assertion a reviewer (or a grading agent) checks against the report.

## Contributing

Issues and pull requests are welcome. Good contributions: evidence patterns for a moat in a stack the sweep or probe does not yet see; a new dead-moat phrase with an example; a public-surface source for a moat (a certificate registry, a marketplace API); an eval case for a product type the two shipped cases do not cover. Keep every change product-neutral and keep the moat definitions attributed. The report template's section numbers are an interface; add sections at the end rather than renumbering.

## Related work

[zackgilbert/moat](https://github.com/zackgilbert/moat) is an earlier, independent skill on the same framework with a 0-to-10 scorecard, the worker ladder and a build list. This skill differs in method (verdicts with evidence, a tracked score with ceiling and bands, the dead-moat sweep, fortify and establish rows, prior re-reads, public-site targets). Both apply Walling's and Vollset's frame; see `CREDITS.md`.

## Licence

MIT, copyright 2026 Don Peters and Intwentyfour Holdings Pty Ltd. See `LICENSE`. The frame is Walling's and Helmer's; see `CREDITS.md`.
