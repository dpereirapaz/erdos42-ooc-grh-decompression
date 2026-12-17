/-
  Pilot · Option 3 — verified GRH → bounded quadratic-nonresidue search
  =====================================================================

  Engineering use: elliptic-curve point decompression (storing only x and one
  bit) needs square roots modulo p; constant-time Tonelli–Shanks needs a fixed
  quadratic nonresidue. The same holds when generating custom fields or
  parameters.

  This file proves, WITHOUT additional assumptions:
    * Soundness: if the search returns `a`, then `a` is not a square modulo p
      (Euler test).
    * Relative completeness: if a nonresidue ≤ B exists, the search up to B
      finds it (and returns the least one).
  And, CONDITIONAL on the Lamzouri–Li–Soundararajan bound (a consequence of the
  GRH for Dirichlet L-functions, verified in Lean on 20-Nov-2026), that the
  search up to ⌊(log p)²⌋ always succeeds for every prime p ≥ 5.

  The LLS bound is introduced as the explicit hypothesis `LLSBound`: this file
  does NOT rebuild the Lean proof of the GRH (≈300,000 lines) nor the LLS deduction.
-/
import Mathlib

namespace ErdosPilot.Nonresidue

/-- Executable Euler test: `a^((p-1)/2) ≡ -1 (mod p)`. -/
def eulerTest (p a : ℕ) : Bool := decide (((a : ZMod p) ^ (p / 2)) = -1)

/-- Linear search for the least nonresidue in `[0, B]`. Cost: ≤ B+1 exponentiations. -/
def findNonresidue (p B : ℕ) : Option ℕ := (List.range (B + 1)).find? (eulerTest p)

variable {p : ℕ} [hp : Fact p.Prime]

/-- The Euler test characterizes exactly the non-squares (p an odd prime). -/
theorem eulerTest_iff (hp2 : p ≠ 2) (a : ℕ) :
    eulerTest p a = true ↔ ¬ IsSquare ((a : ℕ) : ZMod p) := by
  have h2 : 2 < p := lt_of_le_of_ne hp.out.two_le (Ne.symm hp2)
  have : Fact (2 < p) := ⟨h2⟩
  have hne : (-1 : ZMod p) ≠ 1 := ZMod.neg_one_ne_one
  unfold eulerTest
  rw [decide_eq_true_iff]
  by_cases ha : ((a : ℕ) : ZMod p) = 0
  · -- 0 is a square, and 0^(p/2) = 0 ≠ -1
    have hpos : p / 2 ≠ 0 := by omega
    rw [ha, zero_pow hpos]
    constructor
    · intro h; exact absurd h.symm (neg_ne_zero.mpr one_ne_zero)
    · intro h; exact absurd ⟨0, by simp⟩ h
  · rw [ZMod.euler_criterion p ha]
    rcases ZMod.pow_div_two_eq_neg_one_or_one p ha with h | h
    · rw [h]; exact ⟨fun h' => absurd h'.symm hne, fun h' => absurd rfl h'⟩
    · rw [h]; exact ⟨fun _ h' => hne h', fun _ => rfl⟩

/-- **Soundness.** What the search returns is a nonresidue and lies in `[0, B]`. -/
theorem findNonresidue_sound (hp2 : p ≠ 2) {B a : ℕ} (h : findNonresidue p B = some a) :
    a ≤ B ∧ ¬ IsSquare ((a : ℕ) : ZMod p) := by
  have hmem := List.mem_of_find?_eq_some h
  have htest := List.find?_some h
  refine ⟨by simpa [Nat.lt_succ_iff] using List.mem_range.mp hmem, ?_⟩
  exact (eulerTest_iff hp2 a).mp htest

/-- **Relative completeness.** If a nonresidue `≤ B` exists, the search succeeds. -/
theorem findNonresidue_complete (hp2 : p ≠ 2) {B : ℕ}
    (h : ∃ a ≤ B, ¬ IsSquare ((a : ℕ) : ZMod p)) : (findNonresidue p B).isSome := by
  obtain ⟨a, haB, ha⟩ := h
  unfold findNonresidue
  rw [List.find?_isSome]
  exact ⟨a, List.mem_range.mpr (Nat.lt_succ_of_le haB), (eulerTest_iff hp2 a).mpr ha⟩

/-- The search returns the LEAST nonresidue: no `b < a` passes the test. -/
theorem findNonresidue_minimal (hp2 : p ≠ 2) {B a : ℕ} (h : findNonresidue p B = some a)
    {b : ℕ} (hb : b < a) : IsSquare ((b : ℕ) : ZMod p) := by
  unfold findNonresidue at h
  rw [List.range_eq_range'] at h
  have := List.find?_range'_eq_some.mp h
  have hb' := this.2.2 b (Nat.zero_le b)
  by_contra hns
  exact absurd ((eulerTest_iff hp2 b).mpr hns) (by simpa using hb' hb)

/-! ## Connection to the verified GRH -/

/-- Lamzouri–Li–Soundararajan bound (Math. Comp. 2015, Cor. 1.2): under the GRH for
Dirichlet L-functions, for every prime p ≥ 5 there is a nonresidue n_p ≤ (log p)².
The (Dirichlet) GRH is verified in Lean (Alpöge, 20-Nov-2026; certified by the Lean FRO
and the Mathlib Initiative). The LLS deduction has a third-party PUBLISHED Lean proof
(senamakel/conjectures-lean, lls-grh) still without independent replication. Here it is
an explicit hypothesis. -/
def LLSBound : Prop :=
  ∀ p : ℕ, p.Prime → 5 ≤ p →
    ∃ a : ℕ, (a : ℝ) ≤ (Real.log p) ^ 2 ∧ ¬ IsSquare ((a : ℕ) : ZMod p)

/-- Integer budget of the search: ⌊(log p)²⌋. -/
noncomputable def budget (p : ℕ) : ℕ := ⌊(Real.log p) ^ 2⌋₊

/-- **Main theorem (conditional on LLS ⇐ GRH).** For every prime p ≥ 5, the search
with budget ⌊(log p)²⌋ always returns a nonresidue; it never fails. -/
theorem findNonresidue_succeeds (H : LLSBound) (hp5 : 5 ≤ p) :
    ∃ a, findNonresidue p (budget p) = some a ∧ a ≤ budget p ∧
      ¬ IsSquare ((a : ℕ) : ZMod p) := by
  have hp2 : p ≠ 2 := by omega
  obtain ⟨a, haB, ha⟩ := H p hp.out hp5
  have hle : a ≤ budget p := Nat.le_floor haB
  have hsome := findNonresidue_complete hp2 ⟨a, hle, ha⟩
  obtain ⟨b, hb⟩ := Option.isSome_iff_exists.mp hsome
  exact ⟨b, hb, findNonresidue_sound hp2 hb⟩

/-! ## Application: point decompression (square root modulo p) -/

/-- Specification of a square-root routine that USES a nonresidue `z`
(e.g. Tonelli–Shanks): returns `r` with `r² = x` whenever `x` is a square. -/
def SqrtSpec (p : ℕ) (sqrtWith : ZMod p → ZMod p → ZMod p) : Prop :=
  ∀ z x : ZMod p, ¬ IsSquare z → IsSquare x → (sqrtWith z x) ^ 2 = x

/-- Decompression of the y-coordinate of a point on y² = x³ + a·x + b given x. -/
def decompressY (p : ℕ) (sqrtWith : ZMod p → ZMod p → ZMod p) (z : ZMod p)
    (A Bc x : ZMod p) : ZMod p :=
  sqrtWith z (x ^ 3 + A * x + Bc)

/-- **End-to-end decompression correctness.** If the square-root routine meets its
specification and the nonresidue was obtained by the bounded search, the reconstructed
`y` lies on the curve for every valid `x`. -/
theorem decompress_correct {sqrtWith : ZMod p → ZMod p → ZMod p} (hS : SqrtSpec p sqrtWith)
    (hp2 : p ≠ 2) {B z : ℕ} (hz : findNonresidue p B = some z)
    (A Bc x : ZMod p) (hx : IsSquare (x ^ 3 + A * x + Bc)) :
    (decompressY p sqrtWith (z : ZMod p) A Bc x) ^ 2 = x ^ 3 + A * x + Bc :=
  hS _ _ (findNonresidue_sound hp2 hz).2 hx

/-- Parameter-free version: with LLS (⇐ GRH), decompression works for every prime
p ≥ 5 using the nonresidue obtained within budget ⌊(log p)²⌋. -/
theorem decompress_correct_all_primes (H : LLSBound) (hp5 : 5 ≤ p)
    {sqrtWith : ZMod p → ZMod p → ZMod p} (hS : SqrtSpec p sqrtWith) :
    ∃ z ≤ budget p, ∀ A Bc x : ZMod p, IsSquare (x ^ 3 + A * x + Bc) →
      (decompressY p sqrtWith (z : ZMod p) A Bc x) ^ 2 = x ^ 3 + A * x + Bc := by
  obtain ⟨z, hz, hzB, _⟩ := findNonresidue_succeeds H hp5
  exact ⟨z, hzB, fun A Bc x hx => decompress_correct hS (by omega) hz A Bc x hx⟩

/-! ## Executable checks -/

-- p = 7: the nonzero squares are {1,2,4}; the least nonresidue is 3.
example : findNonresidue 7 10 = some 3 := by decide
-- p = 23: n_p = 5
example : findNonresidue 23 20 = some 5 := by decide

end ErdosPilot.Nonresidue
