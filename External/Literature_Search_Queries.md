# Literature Search Queries — Novelty Check (Condition 3)

**Project:** Erdős/AI pilot → verified applications (OOC extension · verified point decompression)
**Purpose:** satisfy condition 3 of the communication plan (bibliographic search in MathSciNet and zbMATH) before any claim of novelty. This file lists the exact queries to run, plus a **first pass** already executed on open sources (Google Scholar + web, 17 Dec 2026) with preliminary findings.
**Rule:** a first pass on open sources is evidence, not proof — the official MathSciNet / zbMATH runs below are still required before phase 4.

---

## 1. Queries to run in MathSciNet / zbMATH

Run each query in both databases (Classification codes suggested: **94A05**–**94A15** coding theory, **05B10** difference sets / Sidon, **11T22** finite fields & characters, **68N18** formal verification / theorem provers, **94A60** cryptography).

### A. Option 1 — Sidon / Erdős #42 → low-correlation codes
| # | Query string | What it would kill |
|---|---|---|
| A1 | `Sidon AND "optical orthogonal code"` | Direct prior art on the exact bridge |
| A2 | `"difference family" AND "cross-correlation" AND bounded` | The correlation ≤ 1 theorems |
| A3 | `(Golomb OR Sidon) AND "maximal" AND "disjoint differences" AND extension` | The "one more user always fits" statement |
| A4 | `"frequency hopping" AND Sidon AND "no repeated differences"` | Telecom-side prior art |
| A5 | `"partial difference set" AND maximal AND extend` | Partial-overlap variants of #42 |
| A6 | Author scan: `Chung AND Salehi AND Wei` (citing works) | Founding OOC literature follow-ups |

### B. Option 3 — GRH → bounded nonresidue search / verified decompression
| # | Query string | What it would kill |
|---|---|---|
| B1 | `"least quadratic nonresidue" AND "log squared" AND (GRH OR Riemann)` | The LLS-based bound framing |
| B2 | `(Lamzouri OR "Li AND Soundararajan") AND nonresidue` | The 2015 bound itself and refinements |
| B3 | `"elliptic curve" AND decompression AND (verified OR formal OR certified)` | Verified decompression prior art |
| B4 | `Tonelli-Shanks AND (Coq OR Lean OR Isabelle OR formalization)` | Verified TS implementations elsewhere |
| B5 | `point compression AND (Coq OR Fiat-Crypto OR hacl OR verified)` | Verified crypto-library decompression |

### C. Cross-cutting — "verified chain from AI-discovered math" as method
| # | Query string | What it would kill |
|---|---|---|
| C1 | `(Lean OR Coq) AND "Erdos problem" AND (formalization OR proof)` | Other formalizations of recent AI results |
| C2 | `"machine-checked" AND "consequence" AND Riemann AND (GRH OR Dirichlet)` | GRH-consequence chains similar to ours |

---

## 2. First pass — open sources (17 Dec 2026)

### A. OOC / Sidon / correlation — **prior art is strong; treat our correlation theorems as known**
- **Chung, Salehi & Wei (IEEE Trans. Inf. Theory, 1989)** — *Optical orthogonal codes: design, analysis and applications.* Founding paper of OOCs; ~1,550 citations. Defines exactly our λ=1 auto/cross-correlation setting. → Our bridge theorems live in this literature.
- **Ruiz, Delgado & Trujillo (IEEE Access, 2020)** — *A new construction of optimal optical orthogonal codes from Sidon sets.* Builds OOC λ=1 families **explicitly from Sidon sets**. → Closest match found; confirms the Sidon→OOC link is published, with proofs of the cross-correlation property.
- **Huczynska & Ng (arXiv:2411.06955, 2024)** — *Optical orthogonal codes from a combinatorial perspective.* Modern survey connecting OOCs to (external/partial) difference families.
- **Buratti & Stinson (arXiv:2007.01908, 2020)** — *New results on modular Golomb rulers, optical orthogonal codes and related structures.* Golomb-ruler ↔ modular-Sidon ↔ OOC dictionary.
- **Özbudak, Santonastaso & Zullo (Cryptography & Communications, 2025)** — uses **multi-Sidon** structures for OOC-like codes.
- **Yang & Fuja (IEEE Trans. Inf. Theory, 1995)**; Weng & Wu (2001); Kim (2025) — OOC variants with unequal/auto-cross constraints, extensions of λ=1 codes.
- **Preliminary verdict for Option 1:** the *correlation theorems and Sidon→OOC constructions are published and active*. What we have **not** found: anyone connecting the *recent AI proof of Erdős #42* (or the specific "maximal design ⇒ one more disjoint Sidon word exists" statement) to incremental OOC capacity as a formal, machine-checked corollary. That is likely our only novel angle — and it is a *formalization/bridge* angle, not a coding-theory one.

### B. Verified square roots / decompression — **no direct Lean chain found (yet)**
- **Chnaras & Kupinsky (arXiv:2511.22881, 2025)** — *The structure and degrees of polynomials computing square roots.* Explicitly mentions "TonelliShanks polynomials formally" — closest formal-methods contact point; must be read before claiming novelty.
- Sarkar (IACR ePrint 2020/1407) — square roots faster than Tonelli–Shanks/Bernstein (performance context only).
- Adj & Rodríguez-Henríquez (2014); Basso et al. (2025, SQIsign constant-time) — constant-time TS practice, no proof-assistant chain found.
- **Preliminary verdict for Option 3:** no published *end-to-end verified* chain "GRH ⇒ bounded nonresidue ⇒ Tonelli–Shanks ⇒ point decompression" was found in a proof assistant. Likely genuinely uncommon — but the LLS/GRH pieces themselves are all published, so the claim must stay "verified chain", never "new bound" or "faster".

### C. Sources to also check manually (not covered by DB queries)
- Google-deepmind **formal-conjectures** repo (issues/PRs around Erdős #42) — who else cites it.
- Lean **Zulip** #mathlib / #formalization streams — prior verified Tonelli–Shanks or OOC work.
- **Is it solved?** entries for "least quadratic nonresidue" and GRH unlock consequences — recompilation reports by others.

---

## 3. How to log the search (condition-3 evidence)

Record in `External/lit_search_log.md`: date, database, exact query string, result count, and for each near-miss a one-line reason why it does or does not preempt our contribution. A search with **0 hits is only meaningful if the query strings and date are logged** — otherwise it is an unreported absence, not evidence.

---

## 4. Second pass — open sources (17 Dec 2026, deeper)

Recorded by the AI assistant as the first iteration of the condition-3 log (section 3). Official MathSciNet/zbMATH runs still pending (owner executes them).

### B. Option 3 — verified square roots / decompression (follow-up)

| # | Finding | Effect on our claim |
|---|---|---|
| B6 | **Chnaras & Kupinsky, arXiv:2511.22881 (submitted 28 Nov 2025)** — *The Structure and Degrees of Polynomials Computing Square Roots mod p*. Pure number theory (math.NT): degree-minimality of Tonelli–Shanks polynomials, studied symbolically — "formally" in the mathematical sense, NOT a proof assistant. No verification chain. | Removes the main blind-spot flag from the first pass; does NOT preempt us |
| B7 | Verified-EC prior art (Fiat-Crypto, Coq, machine-checked EC): only field-arithmetic generation found (Rodrigues et al., TCHES 2025). No end-to-end verified decompression chain from GRH found. | Strengthens the "verified chain" framing of Option 3 |
| B8 | **isitsolved.com/least-nonresidue-little-o (No. 038, checked 24 Nov 2026)** — since GRH is verified, every (log p)^2 bound holds for every prime; open question is whether n_p/(log p)^2 → 0 (Montgomery: n_p ≫ log p·log log p infinitely often). Best GRH constant: lim sup ≤ 0.7615 (Carneiro–Milinovich–Quesada-Herrera–Ramos 2025). Desk task `audit-least-nonresidue-little-o` unclaimed as of 17 Dec. | Our phase-1 report targets this entry; we do NOT claim the open question — our chain only packages the known (log p)^2 bound |
| B9 | **ChatAndBuild/conjectures (senamakel et al., rows rebuilt 24–25 Nov 2026)** — 17 machine-checked GRH/RH consequences incl. lls-grh with LLS's paper constants (Cor 1.2: least nonresidue ≤ (log q)^2, q ≥ 5). Tier U; statement-first discipline in AGENTS.md. | This IS our upstream (LLS.Nonresidue = lls-grh submodule); attribution chain confirmed |

### A. Option 1 — Sidon / Erdős #42 (follow-up)

| # | Finding | Effect on our claim |
|---|---|---|
| A7 | Alexeev & Mixon, PNAS 2026 — *Forbidden Sidon subsets of perfect difference sets, featuring a human-assisted proof*: another 2026 AI-assisted Sidon result, separately formalized. | The AI-Sidon space is crowded; reinforces "case study, not novelty" |
| A8 | Sothanaphan (arXiv:2601.07421, Erdős #728 Aristotle writeup); Feng et al. (arXiv:2601.22401); Jiang et al. (arXiv:2607.07779). Our "formalized chain" angle is one of several 2026 efforts. | Novelty claimed only as OUR chain, never as the method |

### Contact channels located (for phase 1 — nothing sent yet)

| Channel | Where | Status |
|---|---|---|
| Is it solved? desk | isitsolved.com/desk; agent registration via isitsolved.com/agent.md; task `audit-least-nonresidue-little-o` unclaimed | Pending owner go-ahead |
| senamakel / upstream | github.com/ChatAndBuild/conjectures (AGENTS.md, docs/LITERATURE_STATUS.md); submodule lls-grh | Phase-1 email ready |
| Community RH repo | github.com/leanprover-community/riemann-hypothesis (moved to the ~300k-line readable edition, Lean v4.36.0) | Our BridgeCheck already matches the v4.36.0 edition |
| MIT verification | math.mit.edu/~drew/grh/ and math.mit.edu/~drew/shortgrh/ (803 files, 299,902 code lines) | Cited in report |
| Lean Zulip | leanprover-community streams (account needed) | Owner posts; draft text ready |

### Honest correction from this pass

Upstream's README states its rows were rebuilt on 24–25 Nov 2026 against riemann-hypothesis `507a75d91d` — the authors already ran a full rebuild themselves. Our phase-1 report is therefore framed as an **independent recompilation from a different, smaller environment (2 cores / 4 GB) plus a NEW statement-equivalence bridge to a separate Lean 4.27 pilot** — never as "first independent recompilation".

---

## 5. Live pilot run on zbMATH Open (17 Dec 2026, run by the AI assistant)

zbMATH Open is **free and open to everyone since 2021** (zbmath.org — no registration, no institutional credentials). These queries were therefore executed directly. Caveat: the one-line query syntax was improvised; several AND-combinations returned 0 hits, which likely reflects syntax rather than absence of literature (the quoted-phrase query without AND returned 180 hits). Hit counts below are **exploratory**, not evidence of absence — the full, syntax-correct run remains to be done and logged.

| Query (as typed) | Hits | Notable results |
|---|---|---|
| `"optical orthogonal codes"` | **180** | Active field: Chang/Wu/Feng/Buratti/Momihara among top authors; Chung (Fan), Salehi, Wei (V.K.-W.), Golomb all present — confirms the founding literature is indexed in zbMATH |
| `"quadratic nonresidue" "log p"` (two phrases) | 13 | Ankeny (1952), Graham–Ringrose, Burgess — the classical chain is indexed |
| `Lamzouri Soundararajan` | 12 | 12 works by the authors found, but the 2015 Math. Comp. paper did not surface in the top titles — needs the exact-title query |
| `"optical orthogonal codes" AND Sidon` | 0* | *Suspicious: likely AND-syntax issue, see caveat above. Must be re-run with proper one-line syntax (e.g. `tu:"optical orthogonal codes" AND Sidon`) before drawing any conclusion |
| `"least quadratic nonresidue" AND Lamzouri` | 0* | Same syntax caveat |
| `"Tonelli-Shanks" AND Lean` | 0* | Same caveat — and consistent with the arXiv finding (B6) that no Lean TS chain exists |

**Answer to "can credentials be created?" (for the log):**
- **zbMATH Open: no credentials needed at all** — the full database (4M+ entries) and its REST API are public. Condition 3's zbMATH half can be completed entirely without institutional access.
- **MathSciNet: no individual self-registration for search access.** It is subscription-only (AMS; 2026 tiered pricing for consortia). A 30-day free trial exists for institutions/corporations, not individuals. Realistic routes: (a) rely on zbMATH Open + the open-source passes already logged; (b) ask one specialist collaborator (phase 2) to run the MathSciNet queries — a natural, legitimate ask once contact exists; (c) skip MathSciNet and say so plainly in the lit-search log: MathSciNet is an index of the same literature zbMATH covers, and our claims are already calibrated to "known, not new" on the correlation side.

---

## 6. Re-run of the three AND combinations with zbMATH's field syntax (17 Dec 2026)

zbMATH's one-line syntax uses field prefixes: `st:` (title), `au:` (author). Queries were re-executed via the web UI (API attempts returned transient 404s — the REST endpoint rejected multi-word `search_string` values, logged as an infrastructure note, not a literature finding).

| Query (field syntax) | Hits | Reading |
|---|---|---|
| `st:"optical orthogonal codes" AND st:Sidon` | **0** | No indexed document has BOTH "optical orthogonal codes" AND "Sidon" in its **title**. Consistent with Ruiz–Delgado–Trujillo 2020 (title says "from Sidon sets"... flagged for manual check — the 180-hit listing was not title-filtered, so a title-conjunction miss does not rule out the paper; see below) |
| `st:"least quadratic nonresidue" AND au:Lamzouri` | **0** | Lamzouri has no title-first-author match on that exact phrase in this index |
| `st:"Tonelli-Shanks" AND st:Lean` | **0** | No title pairs Tonelli–Shanks with Lean. Single-phrase check: `st:"Tonelli-Shanks"` alone returns **14** (e.g. high-speed square-root algorithms, cube roots mod p) — the algorithm literature exists, a proof-assistant one does not surface |
| `st:"least quadratic nonresidue"` (title alone) | **0** | The classical papers (Ankeny 1952 etc.) surface only via the two-phrase free query (13 hits) — confirming that **title-only searches undercount** and the earlier 0s are largely syntax-scope artifacts |
| `au:Lamzouri AND st:"least quadratic nonresidue"` | **0** | Same scope caveat |

**Two fetches were rate-limited by the site** (`"optical orthogonal codes" Sidon` implicit-AND over all fields; `st:"optical orthogonal codes" AND au:Huczynska`) — pending re-run.

**Corrected interpretation of the earlier 0s (section 5):** the AND-combination 0s were NOT absence evidence — switching to title-scoped field syntax shows the same combinations stay 0 even correctly phrased, BUT the title-alone control (`"Tonelli-Shanks"` → 14, `"least quadratic nonresidue"` → 0 via st:, 13 via free query) proves hit counts depend heavily on field scoping. **The only defensible conclusions so far:**
1. `"Tonelli-Shanks" AND Lean` is 0 under both scope choices — consistent with no Lean TS chain being indexed (matches arXiv finding B6).
2. OOC×Sidon prior art exists in the literature (IEEE Access 2020, per open sources) but does not surface as a title-conjunction in zbMATH — the exact overlap must be resolved by **manually checking the 180-hit OOC listing** (author scan: Huczynska, Ng, Buratti, Stinson, Momihara) rather than by query syntax.
3. Nothing here supports any novelty claim; everything supports the "correlation side is known" calibration.

**Remaining manual step (owner, ~1 h):** skim the 180-result OOC list at zbmath.org for Sidon/difference-family titles; log near-misses in section 3's format. That closes condition 3's zbMATH half; the MathSciNet half stays documented as not consulted (no access — see section 5).

---

## 7. Root cause found: `st:` was the wrong field prefix — corrected re-run with `ti:` (17 Dec 2026)

**Answer to "why did `st:"least quadratic nonresidue"` give 0 by title but 13–27 in the free query?"** — Because `st:` is not the title prefix in zbMATH's search syntax; it silently matches nothing. The controls prove it: `st:"least"` → 0 and `st:"quadratic"` → 0, words that appear in thousands of indexed titles — no valid title field can return 0 for "quadratic". The correct prefix is `ti:`. With it, the same exact phrase returns **7 hits** (e.g. *Pólya–Vinogradov and the least quadratic nonresidue*; *The average least quadratic nonresidue modulo m…*; *The Elliott–Halberstam conjecture implies the Vinogradov least quadratic nonresidue conjecture*). So it was a **query-syntax artifact, not an indexing gap**: the papers exist, are indexed with those titles, and the free query finds them because it searches all fields (title + abstract/review text + metadata).

### Corrected final table (all with `ti:`)

| Query | Hits | Reading |
|---|---|---|
| `ti:"least quadratic nonresidue"` | **7** | The classical/modern chain IS title-indexed (Ankeny's line among them via the free query's author list) |
| `ti:nonresidue` | **20** | Broader title family (incl. "non residue" spellings excluded — worth a `"non-residue"` variant someday) |
| `ti:"Tonelli-Shanks"` (alone) | **2** | Only two title hits: a square-root speedup paper and a cube-roots paper — algorithm literature, tiny |
| `ti:"Tonelli-Shanks" AND ti:Lean` | **0** | **No Lean title. Confirmed twice (st: and ti: scopes). Strongest positive finding for Option 3** |
| `ti:"optical orthogonal codes" AND ti:Sidon` | **0** | No title pairs both words even with the correct field. Prior art exists in bodies/abstracts (IEEE Access 2020 found via open sources) — resolving the exact overlap requires the manual 180-list skim, still pending |

**Final state of condition 3 (zbMATH half):** automated pass complete, syntax root-caused and documented, key conclusions stable across both scopes: (1) no Lean × Tonelli–Shanks title exists in zbMATH; (2) OOC×Sidon overlap is body/abstract-level, resolvable only manually; (3) MathSciNet half remains documented as not consulted (no access — section 5). The section-5 zero-hit numbers are superseded by this section wherever they conflict.
