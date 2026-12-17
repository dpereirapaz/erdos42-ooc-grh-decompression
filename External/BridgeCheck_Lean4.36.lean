/-
  Statement-by-statement comparison: the GRH → LLS chain (Lean 4.36) against the
  pilot (Lean 4.27).

  `LLSBoundPilot` is a LITERAL copy of `ErdosPilot.Nonresidue.LLSBound` from the pilot.
  Here, within Lean 4.36, we prove that LLS's `LeastNonresidueBelowLogSq` implies our
  statement, and audit the theorem `leastNonresidueBelowLogSq_of_GRH`.
-/
import LLS.Nonresidue

namespace BridgeCheck

/-- Literal copy of `ErdosPilot.Nonresidue.LLSBound` (pilot, Lean 4.27). -/
def LLSBoundPilot : Prop :=
  ∀ p : ℕ, p.Prime → 5 ≤ p →
    ∃ a : ℕ, (a : ℝ) ≤ (Real.log p) ^ 2 ∧ ¬ IsSquare ((a : ℕ) : ZMod p)

/-- The LLS statement is STRONGER (it adds `0 < n`) and implies the pilot's. -/
theorem lls_implies_pilot : LLS.LeastNonresidueBelowLogSq → LLSBoundPilot := by
  intro h p hp hp5
  obtain ⟨n, _, hn, hns⟩ := h p hp hp5
  exact ⟨n, hn, hns⟩

/-- And conversely: the pilot's implies LLS's (0 is always a square). -/
theorem pilot_implies_lls : LLSBoundPilot → LLS.LeastNonresidueBelowLogSq := by
  intro h p hp hp5
  obtain ⟨a, ha, hns⟩ := h p hp hp5
  refine ⟨a, Nat.pos_of_ne_zero ?_, ha, hns⟩
  rintro rfl
  exact hns ⟨0, by simp⟩

/-- Exact equivalence of the two statements. -/
theorem lls_iff_pilot : LLS.LeastNonresidueBelowLogSq ↔ LLSBoundPilot :=
  ⟨lls_implies_pilot, pilot_implies_lls⟩

/-- LITERAL copy of the statement `LFunction_ne_zero_of_half_lt_re` of the certified proof
(leanprover-community/riemann-hypothesis, as published by math.mit.edu/~drew/grh). -/
def RHRepoTheorem3 : Prop :=
  ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N) (s : ℂ),
    1 / 2 < s.re → (χ ≠ 1 ∨ s ≠ 1) → DirichletCharacter.LFunction χ s ≠ 0

/-- The GRH hypothesis used by LLS is definitionally the certified Theorem 3. -/
theorem grh_hyp_eq : Erdos985.DirichletLNonvanishingRightOfHalf = RHRepoTheorem3 := rfl

/-- Full chain in this version: certified Theorem 3 ⇒ the pilot's bound. -/
theorem rh_theorem3_implies_pilot : RHRepoTheorem3 → LLSBoundPilot :=
  fun h => lls_implies_pilot (LLS.leastNonresidueBelowLogSq_of_GRH h)

end BridgeCheck

#print axioms LLS.leastNonresidueBelowLogSq_of_GRH
#print axioms BridgeCheck.lls_iff_pilot
#print axioms BridgeCheck.grh_hyp_eq
#print axioms BridgeCheck.rh_theorem3_implies_pilot
