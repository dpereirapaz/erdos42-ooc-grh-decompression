# AI use and responsibility statement

**Project owner:** David (consultant, Data & AI). He is the person accountable for its content.

## What the AI did
- Proposed the application candidates based on what is published on isitsolved.com and erdosproblems.com.
- Wrote the Lean code in `ErdosPilot/*` and `Exec/*`, the Python test bench, and the reports.
- Located, compiled and connected third-party proofs:
  - **Erdős #42:** Shashi456/erdos-formalizations, compact-Cayley route. The solution is by GPT‑5.5 Pro with H. Sandhu.
  - **GRH → LLS chain:** senamakel/conjectures-lean.

## Errors found during the process (an honest trail)
- **One misestimated figure.** We announced that "15 tasks" of compilation remained, but there were 114, because Lean discovers new tasks while compiling. Corrected upon reviewing the log.
- **A version move that was required.** Erdős #42 route B did not compile on Mathlib v4.37 (101 errors). The project was moved to the author's Mathlib version (v4.27) instead of adapting the proof.
- **One wrong constant.** The Wei25519 generator written from memory was not on the curve. The executable's own check detected it (`coincide_Gy=false`) and it was recomputed from A=486662 and u=9.
- **Inherited assumptions, not hidden.** The first version depended on `Erdos42Statement`, `LLSBound` and `SqrtSpec`. All three were declared explicitly and were eliminated one by one.

## What NO person has reviewed
- **The formal statements.** That `IsOOC1`, `crossCorr`, `LLSBound` and `SqrtSpec` say what a specialist understands by them.
- **Novelty.** No MathSciNet or zbMATH search has been performed.
- **The GRH proof.** It was not recompiled here; we rely on its public certification (Lean FRO and Mathlib Initiative, 21‑Nov‑2026).

## What is ours and what belongs to others
- **Ours:** the bridge theorems (correlation ≤ 1 and OOC extension), the connection to Erdős #42, the bounded nonresidue search, verified Tonelli–Shanks with its fast version proven equivalent, the OOC (127,3,1) certificate, and the statement comparison between Lean 4.27 and 4.36.
- **Others':** the Erdős #42 proof, the GRH proof (Alpöge), and the GRH ⇒ LLS deduction.
