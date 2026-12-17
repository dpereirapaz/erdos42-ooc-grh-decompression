# Phase 0 — Internal Review Packet (send to the reviewer)

**To fill before sending:** reviewer name → `[REVIEWER]`, your contact → `[CONTACT]`.
**Reviewer profile:** a technical colleague you trust, who is NOT a specialist in optical codes or cryptography. (A specialist belongs in phase 2 — using one here would contaminate the process.)

---

## Email to the reviewer

Subject: 15-minute favor: read 1 page before we freeze a v1.0 (no specialist knowledge needed)

Hi [REVIEWER],

I am about to freeze v1.0 of a small research pilot (AI-assisted math results, verified
in Lean 4) and I need one internal review before tagging it — on CLARITY, not on the
mathematics (a machine checks the proofs; a specialist reads the statements later, in a
separate phase).

Could you read these three things? ~15 minutes total:

  1. The one-page executive summary (Executive_Summary_1p.pdf, attached).
  2. AI_DISCLOSURE.md — what the AI did, its three documented errors, what no human
     has reviewed.
  3. The README.md of the repository.

Then answer these three questions in the form below (a sentence each is enough):

  Q1 (clarity).  After reading, can you tell what we claim and what we explicitly do
                 NOT claim? If anything reads ambiguous, say which sentence.
  Q2 (tone).     Is anything overstated — especially the four KPI figures on the summary?
  Q3 (accountability). Is the AI-use declaration clear about who is responsible and
                 what nobody has reviewed yet?

One line per question is fine. Nothing is published anywhere, and nothing will be until
your answers are logged and the specialists' phase happens. Your name and one-line
verdict go into the release checklist; you are not co-signing the mathematics.

Thank you,
David
[CONTACT]

---

## Answer form (paste into V1.0_FREEZE_CHECKLIST.md §2, section "Log the outcome")

Reviewer: [REVIEWER]
Date of review: ________
Q1 clarity: ________
Q2 tone: ________
Q3 accountability: ________
Wording fixes to apply before tagging (if any): ________
One-line verdict: ________

---

## What happens after the answers come back

1. Apply any wording fixes to the summary/report (the reviewer's suggested edits only —
   no scope changes; scope is frozen).
2. Fill §2 of `V1.0_FREEZE_CHECKLIST.md` with reviewer name, date, verdict.
3. Run the §1 checklist items (build, audit, executable run, docs language) and tag:
   `git tag -a v1.0 -m "Pilot freeze: 26 theorems, standard axioms only, 401/401 curves"`.
4. Only then is phase 0 closed and phase 1 (community notifications) unblocked.
