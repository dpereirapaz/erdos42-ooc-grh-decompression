# Phase 1 — Formal-community notifications (to send 8–15 Jan)

Three actions, all facts-only. Send nothing until the v1.0 tag exists and the internal review (phase 0 checklist §2) is signed.

NOTE (pattern change per David's informal-first approach): the INFORMAL specialist queries
(Phase 2, rewritten) go FIRST — they do not wait for this tag. This phase remains the
fact-only formal layer (Is it solved? entry + author notices) and keeps its gates.

## 1.1 Is it solved? — recompilation entry (GRH → LLS chain)

Where: the recompilation task thread for senamakel/conjectures-lean / GRH-unlock consequences.
Content: use `Phase1_LLS_Recompilation_Report.md` as-is, minus the personal-email framing.
Facts only: version pins, task count, exit codes, axiom lists, what was NOT recompiled.
Explicitly: "reporting an independent recompilation; not claiming a result."

## 1.2 Notice to Shashi456 (erdos-formalizations, Erdős #42 route B)

Shorter than the LLS report. Key facts:
- Their proof (14,801 lines, compact-Cayley route) was recompiled UNMODIFIED on its native
  Lean/Mathlib v4.27.0 in our pilot repo.
- A first attempt on Mathlib v4.37 gave 101 compatibility errors → we pinned v4.27 rather
  than editing their files.
- Our audit of the external theorems: `Erdos42.FormalConjecturesShape.erdos_42_via_cayley`
  depends on [propext, Classical.choice, Quot.sound] only.
- One question, optional: is anyone porting route B to current Mathlib? We would happily
  test a port.
- Attribution first: their names/link go in every document that mentions the proof.
- Tone note: keep the humble register of David's precedent emails (apology for the time,
  "no need to reply", ethics framing). These are colleagues, not a review board.

## 1.3 Notice to senamakel (conjectures-lean)

Use `Phase1_LLS_Recompilation_Report.md` verbatim (it is addressed to them).

## 1.4 Do / don't for all three

| Do | Don't |
|---|---|
| Logs, exit codes, versions, axioms | "We verified / proved / improved…" |
| "Nothing is published yet; nothing will be before we hear back" | Attaching our pilot repo as if it were a result |
| Attribution of their work in the first line | Asking them to validate OUR pilot (that is phase 2's job, to specialists) |

## 1.5 Success criteria for phase 1 exit

- At least one acknowledgment or reply from the three contacts.
- The Is it solved? entry accepted/posted.
- Zero sentences in any channel that present the pilot's results as an achievement.
