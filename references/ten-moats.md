# The ten-moat frame — reference

Source for moats 1–8: Rob Walling, *The Only SaaS Moats Left in 2026* (MicroConf Europe 2026, Reykjavík) and the companion *Startups For the Rest of Us* episode 855, *The Eight SaaS Moats That Still Work in the Age of AI*, with Einar Vollset. The moat names for 1–8 are the episode page's wording. The talk itself has not been transcribed; where the page and the talk differ, the page governs.

Moats 9 and 10 are this skill's additions, adopted 29 October 2026 so that the frame answers all ten attacks directly. Moat 9 (someone can be held to account) develops the liability note Walling places under moat 4 into a moat of its own. Moat 10 (the incumbent cannot follow you) is Hamilton Helmer's counter-positioning (*7 Powers*, 2016). Reports name the frame as "Walling's eight plus two" and never attribute 9 or 10 to Walling. Every entry below is written for any product; nothing in it is specific to the repo the skill was first built in.

## Contents

1. The premise: why the old moats died
2. The ten moats — definition, codebase evidence, fortify moves, establish moves
3. The dead list — what is never written as a moat
4. The ten attacks
5. Offence: sell the outcome, not the tool
6. Verdict vocabulary and scoring rules

---

## 1. The premise

AI collapsed the cost of writing software. Anything whose defence is *the software itself* can be reproduced by a customer in a weekend, by a competitor in a sprint, or by a platform in a release. What survives is everything that sits **around** the software: who trusts you, what only you record, what you are permitted to do, what nobody re-checks, who has certified you, who is already inside, what you learn from everyone, what you keep running year after year, who carries the loss when you are wrong, and what the obvious attacker cannot do without hurting itself.

**When the repo is an internal operating tool, not a sold product.** Map "customer" to the business the tool serves and score the moats as the defensibility of that business: who trusts it (moat 1 becomes the standing of its accounts or relationships), what it records that exists nowhere else, whether it is permitted to act, whether its outputs are acted on unchecked, who has certified it, who else is inside its web, what it learns from its own history, and what stops being true if it stops running. Say in a scope note under the report banner that this mapping has been made.

Corollary for every assessment: **concede copyability first.** The honest opening line is that the software is the easy part. An investor who has heard the talk stops reading at the first sentence that claims a feature as a moat.

---

## 2. The ten moats

Each entry gives: what the moat is; what counts as evidence in a repo (code, schema, infra, docs); what **fortifies** it where it already exists; what **establishes** it where it is absent; and the trap that makes a claim collapse.

### Moat 1 — Buyers know and trust you

**What it is.** Distribution through people the buyer already trusts: a partner channel, a professional who recommends you, an internal champion. Walling's example: QuickBooks reached small businesses through their accountants.

**Evidence in a repo.** Partner or referral models and routes; practitioner/advisor roles in the auth model; multi-party onboarding flows (the professional invites the client); affiliate or channel code; marketing copy aimed at the intermediary rather than the end user; a partner directory or registry.

**Fortify.** Make the intermediary's job easier than the end user's (a dashboard for the advisor, not just the client); give the intermediary something only they can issue; move the sign-up moment into the intermediary's own workflow; name the channel in the pricing model (per firm, not per user).

**Establish.** Identify who the buyer already trusts in this domain and build the artefact that person hands over. The first signed intermediary matters more than the mechanism, so the recommendation is usually a business-development action with one supporting feature, not a feature alone.

**Trap.** A channel offer is a business arrangement, so a funded copier with better distribution can make the same offer. The defence is being first into the intermediaries, not the mechanism. Say so.

### Moat 2 — You're the system of record

**What it is.** Canonical state that exists only in your system, with other systems and documents wired to it. The strongest form is when a legal or contractual instrument references your record.

**Evidence in a repo.** Data the app originates rather than syncs (decisions, relationships, procedures, annotations, tacit knowledge); stable public identifiers that outside documents can cite; webhooks or exports that downstream systems consume as truth; a schema where the "source of truth" field points inward; audit trails that others depend on.

**Fortify.** Issue a durable identifier other documents can quote; make the record the thing a downstream party reads rather than a copy of it; record what no upstream vendor holds (the human judgement layer); make the record stay true over time (links to moat 8).

**Establish.** Find the state that today lives in nobody's system (a spreadsheet, a head, an email thread) and give it a home with an identifier. Avoid being a mirror of another system; a mirror is an integration, which is on the dead list.

**Trap.** The format or schema is not the moat; the *instance* is. An open schema can be copied; the record pointing at this customer in this registry cannot. Also: "they invested effort entering data" is a switching cost, not a system-of-record moat, because an agent migrates a dataset in an afternoon.

### Moat 3 — You're allowed to act

**What it is.** The software performs consequential actions in the world: moves money, files with a regulator, signs, ships, sends on the customer's behalf. Permission to act is slow for a competitor to acquire.

**Evidence in a repo.** Payment rails, payout logic, e-signature, regulatory filings, outbound actions with legal weight; licences, KYC flows, money-transmitter or payment-facilitator plumbing; agent or automation code that executes rather than proposes.

**Fortify.** Widen the set of actions covered by the existing permission; shorten the gap between the record and the act; make the act auditable so that moat 4 follows.

**Establish.** Either acquire the permission (licence, partnership with a licensed actor) or hold the **lawful variant**: deliver authority-scoped material to the person who is allowed to act, at the moment they need it. Releasing to the authorised actor is an action with weight even when the software never acts itself.

**Trap.** Some products **decline** this moat by doctrine (never auto-act, never hold client money, never convey credentials). That is a legitimate verdict. Record it as DECLINED with the reason, state it to investors as a deliberate line, and do not let later reviews re-open it without new facts.

### Moat 4 — Customers don't check your work

**What it is.** The output is consumed without re-verification. Payroll, tax calculation, compliance filings: the customer trusts the result because checking it costs more than trusting it.

**Evidence in a repo.** Outputs consumed downstream without review steps; compiled artefacts handed to a third party; per-item provenance or verification stamps that let the customer *not* check; signed or watermarked outputs; a confidence or "good enough and it says so" model.

**Fortify.** Attach verifiable provenance to every output so the customer can stop checking; have a trusted third party issue or countersign the output; carry the liability the customer is relying on you to carry (and insure it).

**Establish.** Find the step where the customer currently re-does your work and remove the reason. Usually this means a trust architecture (verification, audit, insurance) rather than a feature.

**Trap.** The flip side is liability. Where the customer stops checking, your error becomes their loss. The same mechanism that earns the moat (per-fact verification) is also the defence, so it must stay named.

### Moat 5 — Someone official already said yes

**What it is.** A regulator, standards body, professional association or the customer's own insurer has certified, accredited or endorsed you, and competitors must clear the same gate. Walling's precise distinction: the *customer's* regulator gates the competitor.

**Evidence in a repo.** Compliance artefacts (ISO, SOC 2, HIPAA, PCI); accreditation flows; practising-certificate or licence verification of users; references to professional bodies; a published open standard whose adoption buys endorsement.

**Fortify.** Convert soft endorsement into hard gating (membership that is checked at sign-up; an insurer's requirement that names you); publish the standard so the body can endorse something readable; renew and widen the certifications.

**Establish.** Map who gates the customer's own conduct (professional body, insurer, regulator) and ask what they would need to see. Cheap early moves: join the relevant association, take a seat on the working group or committee nearest the product's subject, adopt the open standard. Expensive later: certification, which must be sequenced behind the legal answer it depends on.

**Trap.** "We follow best practice" is not an official yes. Only a named third party's gate counts. And openness is a vehicle of this moat (a body cannot endorse a secret), so an open schema is not a weakness here.

### Moat 6 — Everyone's already in it

**What it is.** Network effects or an install base: the product is more valuable because others are in it, and leaving means re-enrolling everyone. Walling frames this around established platforms, not startups.

**Evidence in a repo.** Multi-party models (invites, grants, shared workspaces, roles across organisations); directories; cross-tenant links; per-account webs of participants that must each be re-created to leave.

**Fortify.** Grow the web per account (more parties holding a grant); make the organisation or household, not the individual, the unit; measure it (participants per account, consenting clients per intermediary) so the claim has a number.

**Establish.** For a startup this is a **destination moat**: what moats 1, 2 and 5 compound into once accounts and intermediaries are in. The honest recommendation is to seed it (design the multi-party web now) and refuse to claim market-level network effects until the numbers exist.

**Trap.** Switching cost is dead because an agent migrates data. A per-account web of *humans* who must each re-consent is not migrated by an agent, so that caveat does not reach it. Say which one you mean.

### Moat 7 — Every customer makes you smarter

**What it is.** A learning loop: the product improves from aggregate use in a way a competitor cannot copy by reading the UI. Vollset calls this the strongest moat, and Walling warns the claim needs brand credibility behind it because everyone makes it.

**Evidence in a repo.** Telemetry and analytics pipelines; aggregate models, catalogues or heuristics derived from usage; per-customer adaptation (a single-customer loop counts); feedback captured into product behaviour; a privacy boundary that says what may and may not be learned.

**Fortify.** Name the classes of what is learned (for example the vendor or platform layer, the usage-pattern layer, the commercial-cohort layer) and the guardrails on each; make the loop visible in the product so the customer sees the benefit; keep the single-customer loop even where cross-customer learning is restricted.

**Establish.** Draw the line between aggregate and private first. "Everything except private data" is a usable rule. Then pick the one dataset that compounds (a catalogue of vendors, a library of patterns) and start accumulating it on day one, because it cannot be back-filled.

**Walling's three gates, all required.** (1) Every customer makes the product better for every other customer, not in silos. (2) Customers can take their data out but not what you learned from it. (3) You keep learning, on a real-world clock, from real events; synthetic data does not count, and "you keep learning, or it stops mattering." A dataset that passes only one gate is an asset, not this moat. Vollset's five tests for a compounding worker (see §5) are the operational version of the same gates: takes the action, sees the outcome, changes what it does next, improves results for other customers, keeps the learning with you.

**Trap.** Sensitive inference (health, capability, age) from behaviour is a legal and ethical exposure, not a moat. State the guardrails as part of the moat, not as an afterthought. Rob and Einar call this the moat they are most confident stays ahead of improving models, and also usually the weakest in a young product; both are true, which is why the recommendation is nearly always "start the dataset now".

### Moat 8 — It's hard to keep running

**What it is.** The moat is operations, not the build. Keeping a product true, current and compliant for years across changing vendors, platforms and regulations is work nobody wants to do.

**Evidence in a repo.** Schedulers, workers, cron, watchers; drift and staleness detection; vendor-API churn handling; escrow, retention, key rotation, re-verification; compliance renewals; multi-OS or multi-platform permission handling; runbooks; the ops cost lines in the financial model.

**Fortify.** Lead with what *you* operate, not what the user's device runs; cost the operation honestly (recurring founder-weeks, not "trivial infra"); add the continuity story (escrow, a continuity agreement, what outlives the vendor); turn each maintenance burden into a visible customer benefit (currency, drift alerts).

**Establish.** Ask: what would stop being true if we stopped running? If the answer is "nothing", the product is a build and this moat is absent. The establish move is to take on an ongoing obligation the customer cannot carry (monitoring, renewal, re-verification) and price it.

**Evidence rule.** A scheduler in the repo is build; a scheduler that fired this week is operation. Check logs, heartbeats, loaded agents, crontabs and the hosting platform's run history before writing HELD. A paused or never-started operation is PARTIAL at best, however complete the code, and the report says since when it has been paused.

**Trap.** "Hard to build" is not "hard to keep running". Years of effort are on the dead list. Only the recurring operation counts, and it is also a weakness seen from the buyer's side (will you still be here?), so the continuity answer must be named beside it.

### Moat 9 — Someone can be held to account

**What it is.** When the output is wrong, a named party carries the loss: professional indemnity or cyber insurance, a bond, an escrow or continuity arrangement with a named counterparty, a contractual indemnity, a fiduciary or statutory duty, a licensed human who signs. The customer is buying the right to be made whole, not only the output. A clone has nobody to sue, and a model will not hold a policy.

**Evidence in a repo.** An insurance line in the cost model with a named cover and an inception date; terms or an SLA that promise something (an indemnity, a liability cap above zero, a remedy) rather than only excluding liability; an escrow, bond or continuity agreement with a named counterparty and an annual fee; countersigned or signed-off outputs; a licensed person named in the flow; a claims or incident procedure that says who pays.

**Fortify.** Convert each disclaimer into a promise with a number behind it; name and price the counterparty of every continuity promise the sales material makes; raise the cap where customers rely most; show the accountable party in the product (who signed this, who insures it).

**Establish.** Find the sentence in the sales material that asks the customer to trust you and ask who pays if it is wrong. Buy the cover or arrangement that makes the sentence true, and put its cost in the model before the first external customer.

**Trap.** A limitation-of-liability clause is the opposite of this moat, and "we take security seriously" is posture. Accountability pays only when it lets a customer stop checking, so it is scored beside moat 4, not instead of it: moat 4 is whether the customer re-verifies, moat 9 is who carries the loss when nobody did. A free tool can hold 4 without 9; an insured service whose work is still reviewed holds 9 without 4.

### Moat 10 — The incumbent cannot follow you

**What it is.** Helmer's counter-positioning: your model is one the obvious attacker cannot adopt without damaging its own business, by cannibalising a revenue line, conflicting with its own customers or owners, taking on a legal exposure it has organised itself to avoid, or breaking a promise it has already made. The attacker sees you and chooses not to follow, and the reason is structural, not inattention.

**Evidence in a repo.** A competitor or threat section that names the obvious attacker and states in one sentence what it would have to give up; a pricing or doctrine choice the incumbent's model forbids (flat where they are per-seat, neutral where they are the owner, never-act where their product is the actor); a public commitment of the incumbent's that you contradict; dated evidence that the incumbent has declined the move (a closed feature request, a statement, a roadmap).

**Fortify.** Write the attacker's collateral damage in one dated sentence and keep it current; widen the gap by adopting more of what they cannot; watch for the moment the incumbent's incentives change (a new revenue line, an acquisition, a regulatory shift) and re-test at every assessment.

**Establish.** Pick the position the incumbent cannot occupy rather than the feature it has not shipped. It is usually a doctrine or a business model, not code, and it usually costs you something as well (revenue forgone, a market declined), which is what makes it credible.

**Trap.** "They haven't noticed" is a head start and "they won't bother" is a guess; only "they cannot without cost X to themselves" counts, and the test is to name X. Being different from the incumbent is not counter-positioning; the difference has to be one they cannot copy for their own reasons. The moat decays when the incumbent's incentives change, so it is never written as permanent.

**How 9 and 10 relate to the ten attacks.** Moat 9 is the direct answer to attacks 1 (a vibe-coded copy has nobody to sue) and 6 (a model carries no policy). Moat 10 is the direct answer to attacks 2 and 4 (parity and the platform shipping it free), which moats 1–8 answer only indirectly.

---

## 3. The dead list

Never written as a moat, in any report produced under this frame:

- unique feature sets
- clever code, complex code, years of development, "I wrote a bunch of code and it took a while"
- integrations (breadth of connectors)
- switching costs and data lock-in (browser agents migrate a dataset in an afternoon)
- UX familiarity
- first-mover, whitespace, "nobody has built this", "unoccupied" — a **head start**, not a moat
- "differentiated", "unique", "secret sauce", "killer feature" — posture or product language, not a moat
- owned traffic and SEO — **weakened, not dead** (Walling rates it 50/50): agents now find things by a different route than humans, so a ranking is a channel to keep, not a defence to claim

When a repo's own documents use these words as defences, the report re-labels each one: say which real moat (if any) the claim actually belongs to, or say it is a head start.

---

## 4. The ten attacks

Supply side:
  (1) customers vibe-code it themselves;
  (2) competitors reach feature parity;
  (3) open source gets good enough;
  (4) platforms ship the feature free;
  (5) agencies build custom software at SaaS-ish prices; and
  (6) AI models absorb the product.

Demand side:
  (7) the customers stop existing;
  (8) per-seat revenue disappears (one model does ten seats' work);
  (9) the roles you serve vanish; and
  (10) the workflow step becomes obsolete.

Every report answers all ten in one sentence each. An attack with no honest answer is a finding, not a gap to paper over.

---

## 5. Offence

The offence half of the frame is Einar Vollset's (MicroConf Europe 2026, *How to Unfuck Your SaaS*; SFTROU 836 and 855). The defence tells the owner what is real; the offence tells them where the business can go. Every report's §7 covers the five items below.

**Vollset's three options.**
  (1) **Move faster with AI.** Table stakes; everyone has it, so it is not a moat and the report does not count it as one.
  (2) **Charge the agents.** Make the product easy for AI agents to reach (an MCP server, a public API, agent-readable pages) and work out how to charge them. Vollset is open about not knowing how many businesses this fits. There are now two parallel tracks for being found, *how humans find things and how agents find things*, and a product can be strong on one and absent on the other.
  (3) **Move into labour markets.** Businesses spend far more on salaries than on software, and SaaS has always competed with manual work. "Somebody is going to go to your customer and sell the outcome without the employee having to do the clicking." Vollset calls this the biggest opportunity for most founders, and an existing product has an edge an AI-native startup lacks: customers, industry knowledge and trust.

**The AI worker ladder.** Place the product on it, say which rung is reachable, and say whether a declined moat 3 caps it by choice:
  (1) **SaaS dashboard**: shows data; a person does the chasing.
  (2) **AI assistant**: drafts the output; a person decides and sends. Most chat and insights features are here, not on rung 3.
  (3) **AI worker**: takes the action itself, choosing whom to contact, sending, following up, with no human approving each step. "Stage 3 reaches the labour budget."
  (4) **Compounding AI worker**: outcomes improve the next action across customers. "Stage 4 creates the durable advantage." Rung 3 without the loop does not qualify.
A product whose doctrine is never to act (moat 3 DECLINED) sits at rung 2 by choice; the report says so and names what the doctrine costs (the labour budget), so the owner is choosing with the price visible. Automation whose output nobody receives or acts on is not a worker.

**The five tests for a compounding worker.** Pick one candidate first job (the product can take the action or nearly can, the outcome shows in the product's own data, and no platform it sits on sees that outcome), then mark each test pass, fail or needs building:
  (1) does the product take the action?
  (2) can it see what happened afterwards?
  (3) does the outcome change what it does next?
  (4) can the lesson improve results for other customers?
  (5) does the accumulated learning stay with you? ("That's the crucial part.")
Tests 3 to 5 are moat 7's three gates seen from the worker's side, so a passing worker moves moat 7's verdict. If tests 2 or 3 fail today, the cheap move is to start logging outcomes now so the data exists before the worker ships.

**The warning.** "I make an AI receptionist, then the next day there's a gazillion AI receptionists." Moving into labour alone is copyable in a release; only the learning loop (rung 4, moat 7) defends it. A §7 that recommends becoming the worker without naming the loop is a feature recommendation and fails the dead-list question.

**The 10x question** (Field Guide). At the product's real price: "I'm charging $75 a month; what would I have to do for the same customer to happily pay $750?" Use the most common tier. The answer is almost always an outcome, which is the offence version of "sell the outcome, not the tool".

**Sell the outcome, not the tool.** Price the result the customer wants with the software inside it; the Conversation-Guarantee shape (money back if the outcome does not arrive) is this move applied to a consumer product, and a per-outcome or flat outcome fee is its B2B form. Where outcome pricing collides with a promise the product has already made ("never a per-transaction fee"), say so as a founder decision rather than resolving it in the report.

**Keep shipping** is not on this list as a moat: AI makes building faster for everyone.

---

## 6. Verdict vocabulary and scoring rules

Verdicts per moat, one of:

- **HELD** — present and real today, with evidence that exists outside the roadmap (a signed partner, a running operation, a certificate, a record others cite).
- **HELD in design** — fully specified in the architecture but not yet real (zero customers, zero partners, unverified legal form). Say what makes it real.
- **PARTIAL** — present but weak, narrow, or dependent on something unbuilt. Name the dependency.
- **ABSENT** — not present, with the reason (by sequencing, by oversight, or because the domain does not offer it).
- **DECLINED by doctrine** — deliberately not pursued, with the stated grounds and the lawful or honest variant held instead. Closed to re-opening without new facts.

Points, for the moat score (equal weights, out of 30): HELD 3 · HELD in design 2 · PARTIAL 1 · ABSENT 0 · DECLINED 0. The ceiling is 30 less 3 per declined moat, so a doctrine is shown as a choice, not a failure. The potential score re-scores each moat at the verdict its recommendations would reach; the script `scripts/moat-score.py` does the arithmetic and refuses to re-open a declined moat.

**What the number means, in plain words.** Read the score against the ceiling, not against 30, because a declined moat lowers the ceiling by choice.

| Score | Band | What it says about the product |
|---|---|---|
| 0–5 | **Build** | A build, not a business yet. Everything of value is in the software, which is copyable. The honest pitch is the thesis and the plan. |
| 6–11 | **Designed** | The defences are thought through and specified, and almost none is real. Typical of pre-launch and early access. One or two first signed things (a partner, a certificate, an operation that has run for weeks) move it to the next band. |
| 12–17 | **Emerging** | Several defences are real on a first instance. The copyability answer can be given with evidence, and a funded copier could still match most of it. |
| 18–23 | **Established** | Most defences are real. Copying the software no longer gets a competitor the business; they would need permissions, partners or years. |
| 24–30 | **Entrenched** | The defences compound (record, network, official yes, operation). The software can still be copied, and copying it gains nothing. |

**No score means uncopyable.** Software is always copyable, and this frame starts by conceding that. The number says how much of what *surrounds* the software is real today: 30 means all ten defences are real, not that the product cannot be rebuilt. A competitor can always rebuild the software; at 30 they would be rebuilding the part that does not matter.

The potential score has a band too, and the gap between the two bands is the sentence for the owner: "Designed today, Established if the recommendations are done" says more than "10 to 23".

Scoring rules:

- Evidence is a file and line, a schema field, a route, an infra resource, a contract or a dated external fact. "The README says we are defensible" is a claim, not evidence.
- Never conclude from absence of evidence that something is absent in the business; say "no evidence found in the repo" and name what evidence would settle it.
- Where the product has modes, tiers or editions, score per mode. A moat held only by the paid tier is not held by the product most users start in.
- Three or four of the ten often route through one external dependency (a legal answer, a first signed partner, a certification). Name that single point and which moats hang on it.
- A moat that rests on a feature is re-scored to the moat the feature actually serves, or struck.
- **The buyer's eye is different from the founder's.** Acquirers in diligence (Vollset, SFTROU 836) price five things: hardware–software coupling, two-sided network effects, a communication graph that accumulates inside the product, proprietary data with a closed feedback loop ("the data has to flow in but not flow out"), and operational embed with switching costs. Four map onto moats 6, 2, 7 and 6; the fifth is the switching cost this frame refuses to count as a defence. The report's §10 says in one sentence which of the five a buyer would see, so the owner is not surprised when a buyer prices something the founder's frame told them not to rely on. Some private-equity buyers will not look at a company with none of the five.
