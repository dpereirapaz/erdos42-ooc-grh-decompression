# Erdős/AI pilot → coding · Options 1 and 3

Lean 4 project (Mathlib, toolchain `leanprover/lean4:v4.27.0`, the version of the external Erdős #42 proof) + Python test bench.
Date: 16‑Dec‑2026.

## Status (updated 23:30)

| Piece | Status |
|---|---|
| Option 1: codes corollary | ✅ **Assumption-free** (`new_codeword_unconditional`) |
| External Erdős #42 proof (route B, 14,800 lines) | ✅ Recompiled here, standard axioms only, no `sorry` |
| Tonelli–Shanks | ✅ Verified (`tonelliShanks_correct`, satisfies `SqrtSpec`) |
| Point decompression via Tonelli–Shanks | ✅ Verified for each p (`decompress_TS_correct`) |
| Option 3 for every prime | ✅ `LLSBound` is covered by the GRH → LLS chain (see below); depends on the public certification of the GRH |
| Recompilation of the GRH → LLS chain (`LLS.Nonresidue`) | ✅ 18,455 of 18,455 tasks, 0 errors (17‑Dec, 06:43–08:33) |
| Statement comparison (`External/BridgeCheck_Lean4.36.lean`) | ✅ `lls_iff_pilot`, `grh_hyp_eq`, `rh_theorem3_implies_pilot`, standard axioms only |
| Fast executable version | ✅ Proven identical to the verified one (`FastPow`: `fpow_eq`, `tonelliShanksFast_eq`, `findNonresidueFast_eq`) |
| Real OOC certificate | ✅ OOC (127, 3, 1) checked by Lean's kernel, no `native_decide` (`ErdosPilot/OOCCert.lean`) |

## How to reproduce

```bash
lake exe cache get          # downloads precompiled Mathlib
lake build                  # builds ErdosPilot/Sidon.lean and ErdosPilot/Nonresidue.lean
lake env lean Audit.lean    # prints the axioms of each key theorem
python3 bench/bench.py      # regenerates bench/results.json, op1.png, op3.png
```

Audit result: the key theorems depend only on `propext`, `Classical.choice`, `Quot.sound` (the standard axioms). There is no `sorry`, no new `axiom`, and no `native_decide`.

## Option 1: Erdős #42 → low-correlation codes (`ErdosPilot/Sidon.lean`)

| Theorem | What it guarantees |
|---|---|
| `noSharedDiff_iff` | The set form `(A−A)∩(B−B) ⊆ {0}` is equivalent to the element-wise condition |
| `crossCorr_le_one` | No shared differences ⇒ cross-correlation ≤ 1 **at every shift** |
| `autoCorr_le_one` | A Sidon word ⇒ out-of-phase autocorrelation ≤ 1 |
| `IsOOC1.correlation_le_one` | An OOC with λ=1 has both guarantees |
| `IsOOC1.insert` | Adding a Sidon word that shares no differences preserves the OOC λ=1 property |
| `noSharedDiff_of_nat`, `isSidon_cast` | Passage from the ℕ statement (Formal Conjectures) to the ℤ model |
| `erdos42_new_codeword` | **Corollary.** Assuming Erdős #42, against any maximal Sidon design there exists a new word of weight M with autocorrelation ≤ 1 and cross-correlation ≤ 1 |

Everything is proven in an arbitrary abelian group, so it applies both to the aperiodic case (ℤ) and to the cyclic case (`ZMod n`).

**Explicit assumption:** `Erdos42Statement`. It is the statement of Erdős #42 solved by GPT‑5.5 Pro. Its Lean proof is external and is linked from google-deepmind/formal-conjectures. This project does not recompile it: next step, import it and check with `comparator` that the statement matches.

**Test bench** (Python): A is a maximal Sidon set in [1,N], built two ways — Mian–Chowla order and a random order. B is obtained by greedy search with restarts, sharing no differences with A.

| N | \|A\| | \|B\| greedy (Mian–Chowla A / random A) | max. cross-correlation | max. autocorrelation of B |
|---|---|---|---|---|
| 100 | 11 | 4 / 5 | 1 | 1 |
| 1,000 | 25–27 | 10 / 12 | 1 | 1 |
| 5,000 | 45–50 | 20 / 27 | 1 | 1 |

Reading: the theoretical guarantee of Erdős #42 is tiny, on the order of √(log log N / log log log N), practically constant at these scales. Greedy search finds much larger words, around 0.3–0.6·√N. **The theorem's value lies in the existence guarantee for any design, not in the size.** The measured correlations confirm the Lean theorems in every case.

## Option 3: GRH → bounded nonresidue search / decompression (`ErdosPilot/Nonresidue.lean`)

| Theorem | What it guarantees | Conditional? |
|---|---|---|
| `eulerTest_iff` | The Euler test `a^(p/2) = −1` ⇔ `a` is not a square mod p | No |
| `findNonresidue_sound` | What the search returns is a nonresidue within the budget | No |
| `findNonresidue_complete` | If a nonresidue ≤ B exists, the search finds it | No |
| `findNonresidue_minimal` | Returns the **least** nonresidue | No |
| `findNonresidue_succeeds` | For every prime p ≥ 5, the search with budget ⌊(ln p)²⌋ **never fails** | Yes, on `LLSBound` |
| `decompress_correct` | Decompression of y² = x³+ax+b is correct, given a square root satisfying `SqrtSpec` | No |
| `decompress_correct_all_primes` | The above for every prime p ≥ 5, with a nonresidue ≤ ⌊(ln p)²⌋ | Yes, on `LLSBound` |

**Explicit assumptions:**
- `LLSBound`: the bound n_p ≤ (ln p)² of Lamzouri, Li and Soundararajan (2015). It follows from the GRH for Dirichlet L-functions, which was verified in Lean on 20‑Nov‑2026 (Alpöge; certification by the Lean FRO and the Mathlib Initiative). For the LLS deduction there is a third-party published Lean proof, without independent replication.
- `SqrtSpec`: the specification of the square-root routine (Tonelli–Shanks). Not verified here.

**Test bench:** least nonresidue of real primes against the guaranteed budget.

| Prime | bits | n_p | budget ⌊(ln p)²⌋ |
|---|---|---|---|
| P‑256 | 256 | 3 | 31,486 |
| secp256k1 | 256 | 3 | 31,486 |
| Curve25519 | 255 | 2 | 31,241 |
| P‑384 | 384 | **19** | 70,845 |
| P‑521 | 521 | 3 | 130,414 |
| BN254 | 254 | 3 | 30,898 |
| BLS12‑381 | 381 | 2 | 69,633 |
| Goldilocks | 64 | 7 | 1,967 |
| BabyBear | 31 | 11 | 458 |
| Mersenne‑31 | 31 | 3 | 461 |

Over 2,000 random 256-bit primes, the worst n_p observed was 41, against a guaranteed budget of 31,486. For NTT, the least prime p ≡ 1 (mod 2³²) has 37 bits, versus the roughly 74 bits allowed by the Bach–Sorenson bound.

Reading: the guaranteed bound is between 40 and over 40,000 times larger than the real case. **This adds no speed — it adds certification**: a generic routine with a fixed, proven budget.

## Files added in the second iteration
- `External/Erdos42RouteB.lean`: external Erdős #42 proof (Shashi456/erdos-formalizations, compact-Cayley route).
- `ErdosPilot/Erdos42Closed.lean`: `erdos42Statement_holds` and `new_codeword_unconditional`.
- `ErdosPilot/TonelliShanks.lean`: implementation, loop invariant (`go_spec`) and correctness.
- `Audit42.lean`: axiom audit of all of the above.

## GRH → LLS chain (third iteration)

`LLS.Nonresidue` from senamakel/conjectures-lean was compiled (Lean v4.36.0, Mathlib `fc4f59e5`), with the script `External/run_llscheck.sh`. Then `External/BridgeCheck_Lean4.36.lean` (output in `External/bridge_audit.log`):

| Theorem | Result | Axioms |
|---|---|---|
| `LLS.leastNonresidueBelowLogSq_of_GRH` | GRH (Dirichlet) ⇒ there is a nonresidue ≤ (log p)² for every prime p ≥ 5 | standard |
| `lls_iff_pilot` | The LLS statement ⇔ literal copy of our `LLSBound` (LLS adds `0 < n`, which is irrelevant because 0 is a square) | standard |
| `grh_hyp_eq` | The GRH hypothesis of LLS is **by definition** (`rfl`) the certified Theorem 3, `LFunction_ne_zero_of_half_lt_re` | standard |
| `rh_theorem3_implies_pilot` | Certified Theorem 3 ⇒ `LLSBound` | standard |

Honest scope:
- The comparison with the pilot is done in Lean 4.36 over a **literal copy** of `LLSBound`, because imports are impossible across Lean versions. The copy is textually identical and uses only stable Mathlib notions (`Nat.Prime`, `Real.log`, `ZMod`, `IsSquare`).
- The GRH proof (riemann-hypothesis) has **not** been recompiled here. Its public certification is used: Lean FRO and Mathlib Initiative, 21‑Nov‑2026, plus several independent verifiers (math.mit.edu/~drew/grh).
- `grh_hyp_eq` compares against the statement as published by that certification. A literal connection to the GRH repository's `.olean` would require compiling it.

## Executable validation (fourth iteration)

`lake env lean --run Exec/Main.lean` (writes `bench/decompress_run.csv`):
- Cross-check of the verified vs. the fast version on every square of ℤ/p for p ∈ {17, 97, 257, 7681, 12289}: **20,336/20,336** matches.
- P‑256, secp256k1, P‑384, Wei25519: **401/401** random decompressions correct and the standard generator recovered on all four.
- The Wei25519 generator is derived from A = 486662 and u = 9 (an earlier hand-copied constant was wrong; see AI_DISCLOSURE.md).

## What remains (next steps)
1. (Done: GRH → LLS chain compiled and statements compared.)
2. Close the GRH with the riemann-hypothesis proof. In the rewritten version it is about 300,000 lines; it probably exceeds this environment's memory (4 GB).
3. Extract code (C/Rust) with a verification chain.
4. Option 1: extract the constructive algorithm from the #42 proof and compare it with greedy search on real OOC and quasi-cyclic LDPC designs.
