Subject: Independent recompilation report: LLS.Nonresidue (GRH → least nonresidue ≤ (log p)^2)

Hi,

Short factual report — no claims, just what we ran. If this duplicates work you
already know of, feel free to say so and we will simply link to yours.

WHAT WAS RECOMPILED
  senamakel/conjectures-lean — target LLS.Nonresidue
  Lean v4.36.0, Mathlib fc4f59e5, 2 cores / 4 GB RAM, Linux
  17 Dec 2026, 06:43 → 08:33 CET: 18,455 / 18,455 build tasks, 0 errors.
  Script: External/run_llscheck.sh (in our repo; also below).
  status.log:  START 06:43:00 · BUILD_EXIT 0 08:33:04 · BRIDGE_EXIT 0 08:36:51

AXIOMS (#print axioms)
  LLS.leastNonresidueBelowLogSq_of_GRH : [propext, Classical.choice, Quot.sound]
  (all four BridgeCheck theorems: same standard set)

STATEMENT COMPARISON (BridgeCheck.lean, all inside Lean 4.36)
  • lls_iff_pilot: LLS.LeastNonresidueBelowLogSq ⇔ a literal copy of the pilot's
    LLSBound (LLS adds 0 < n, which is irrelevant because 0 is a square).
  • grh_hyp_eq: Erdos985.DirichletLNonvanishingRightOfHalf = the statement of
    LFunction_ne_zero_of_half_lt_re as published by the MIT verification page —
    by definition (rfl).

NOT RECOMPILED
  Unconditional/LLSUnconditional.lean (needs the RH modules); the GRH proof
  itself (≈300k lines — beyond our 4 GB machine; we rely on the Lean FRO /
  Mathlib Initiative certification of 21 Nov 2026).

CONTEXT
  This came out of a small pilot (a data/AI practitioner, using an AI assistant)
  that connects recent AI-assisted math results to Lean-verified engineering
  applications. We know from your README that you rebuilt all rows on 24-25 Nov
  2026 against riemann-hypothesis 507a75d91d - our run is an INDEPENDENT
  recompilation from a different, smaller environment (2 cores / 4 GB, no build
  cache reuse), plus a statement-equivalence bridge (lls_iff_pilot, grh_hyp_eq,
  53 lines, statements only) connecting your chain to a separate pilot on Lean
  4.27. Logs and scripts available on request - nothing is published yet, and
  nothing will be before we hear back from you.

Thanks,
David
[contact]
