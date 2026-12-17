/-
  Option 3 · Verified Tonelli–Shanks
  ==================================

  Executable implementation of Tonelli–Shanks (bit-by-bit variant, without the
  search for the smallest i) over ZMod p, and a proof that it satisfies `SqrtSpec`:
  if `z` is a nonresidue and `x` is a square, the result `r` satisfies `r² = x`.

  With this, `decompress_correct` no longer depends on an assumed square-root
  routine: the chain "nonresidue found by search → Tonelli–Shanks → decompressed
  point" is verified end to end.
-/
import ErdosPilot.Nonresidue

namespace ErdosPilot.TonelliShanks

open ErdosPilot.Nonresidue

variable {F : Type*} [CommRing F] [DecidableEq F]

/-- Main loop. Precondition at level `k`:
`t^(2^k) = 1`, `c^(2^k) = -1`, `r² = n·t`. -/
def go : ℕ → F → F → F → F
  | 0, _, _, r => r
  | k + 1, c, t, r =>
      if t ^ (2 ^ k) = 1 then go k (c ^ 2) t r
      else go k (c ^ 2) (t * c ^ 2) (r * c)

omit [DecidableEq F] in
lemma sq_eq_one [IsDomain F] {x : F} (h : x ^ 2 = 1) : x = 1 ∨ x = -1 := by
  have : x * x = 1 := by rw [← sq]; exact h
  exact mul_self_eq_one_iff.mp this

/-- **Loop invariant.** -/
theorem go_spec [IsDomain F] (n : F) : ∀ (k : ℕ) (c t r : F),
    t ^ (2 ^ k) = 1 → c ^ (2 ^ k) = -1 → r ^ 2 = n * t → (go k c t r) ^ 2 = n
  | 0, c, t, r, ht, _, hr => by
      simp only [pow_zero, pow_one] at ht
      simp [go, hr, ht]
  | k + 1, c, t, r, ht, hc, hr => by
      unfold go
      have hc2 : (c ^ 2) ^ (2 ^ k) = -1 := by
        rw [← pow_mul, mul_comm, ← pow_succ]; exact hc
      split_ifs with h
      · exact go_spec n k (c ^ 2) t r h hc2 hr
      · have htk : t ^ (2 ^ k) = -1 := by
          rcases sq_eq_one (show (t ^ (2 ^ k)) ^ 2 = 1 by
            rw [← pow_mul, ← pow_succ]; exact ht) with h1 | h1
          · exact absurd h1 h
          · exact h1
        refine go_spec n k (c ^ 2) (t * c ^ 2) (r * c) ?_ hc2 ?_
        · rw [mul_pow, htk, hc2]; ring
        · rw [mul_pow, hr]; ring

/-- Tonelli–Shanks with `p − 1 = 2^S · Q` (S ≥ 1, Q odd) and nonresidue `z`. -/
def tonelliShanks (S Q : ℕ) (z n : F) : F :=
  if n = 0 then 0 else go (S - 1) (z ^ Q) (n ^ Q) (n ^ ((Q + 1) / 2))

variable {p : ℕ} [hp : Fact p.Prime]

/-- **Correctness of Tonelli–Shanks** over ZMod p. -/
theorem tonelliShanks_correct {S Q : ℕ} (hS : 1 ≤ S) (hQ : Odd Q) (hpq : p - 1 = 2 ^ S * Q)
    {z n : ZMod p} (hz : ¬ IsSquare z) (hn : IsSquare n) :
    (tonelliShanks S Q z n) ^ 2 = n := by
  unfold tonelliShanks
  split_ifs with h0
  · simp [h0]
  have hp2 : p ≠ 2 := by
    rintro rfl
    apply hz
    -- in ZMod 2 everything is a square
    fin_cases z <;> [exact ⟨0, rfl⟩; exact ⟨1, rfl⟩]
  have hhalf : p / 2 = 2 ^ (S - 1) * Q := by
    have h2S : 2 ^ S = 2 * 2 ^ (S - 1) := by
      rw [← pow_succ']; congr 1; omega
    have hp1 : 1 ≤ p := hp.out.one_lt.le
    have : p = 2 * (2 ^ (S - 1) * Q) + 1 := by
      have := hpq; rw [h2S] at this; rw [← mul_assoc]; omega
    omega
  have hz0 : z ≠ 0 := by rintro rfl; exact hz ⟨0, by simp⟩
  -- Euler: z^(p/2) = -1, n^(p/2) = 1
  have hzE : z ^ (p / 2) = -1 := by
    rcases ZMod.pow_div_two_eq_neg_one_or_one p hz0 with h | h
    · exact absurd ((ZMod.euler_criterion p hz0).mpr h) hz
    · exact h
  have hnE : n ^ (p / 2) = 1 := (ZMod.euler_criterion p h0).mp hn
  obtain ⟨k, hk⟩ := hQ
  apply go_spec n (S - 1)
  · rw [← pow_mul, mul_comm, ← hhalf]; exact hnE
  · rw [← pow_mul, mul_comm, ← hhalf]; exact hzE
  · rw [hk, show (2 * k + 1 + 1) / 2 = k + 1 by omega, ← pow_mul, ← pow_succ']
    congr 1; ring

/-- Tonelli–Shanks satisfies the `SqrtSpec` specification used in `decompress_correct`. -/
theorem tonelliShanks_sqrtSpec {S Q : ℕ} (hS : 1 ≤ S) (hQ : Odd Q)
    (hpq : p - 1 = 2 ^ S * Q) : SqrtSpec p (tonelliShanks S Q) :=
  fun _ _ hz hx => tonelliShanks_correct hS hQ hpq hz hx

/-- **End-to-end verified point decompression** (no assumed routine):
nonresidue obtained by the bounded search + verified Tonelli–Shanks. -/
theorem decompress_TS_correct {S Q : ℕ} (hS : 1 ≤ S) (hQ : Odd Q) (hpq : p - 1 = 2 ^ S * Q)
    (hp2 : p ≠ 2) {B z : ℕ} (hz : findNonresidue p B = some z)
    (A Bc x : ZMod p) (hx : IsSquare (x ^ 3 + A * x + Bc)) :
    (decompressY p (tonelliShanks S Q) (z : ZMod p) A Bc x) ^ 2 = x ^ 3 + A * x + Bc :=
  decompress_correct (tonelliShanks_sqrtSpec hS hQ hpq) hp2 hz A Bc x hx

/-- Version for every prime p ≥ 5, conditional only on `LLSBound` (⇐ GRH). -/
theorem decompress_TS_all_primes (H : LLSBound) (hp5 : 5 ≤ p) {S Q : ℕ} (hS : 1 ≤ S)
    (hQ : Odd Q) (hpq : p - 1 = 2 ^ S * Q) :
    ∃ z ≤ budget p, ∀ A Bc x : ZMod p, IsSquare (x ^ 3 + A * x + Bc) →
      (decompressY p (tonelliShanks S Q) (z : ZMod p) A Bc x) ^ 2 = x ^ 3 + A * x + Bc :=
  decompress_correct_all_primes H hp5 (tonelliShanks_sqrtSpec hS hQ hpq)

/-! ## Executable checks (p = 17: p − 1 = 2⁴·1, nonresidue 3) -/
example : findNonresidue 17 20 = some 3 := by decide
-- 2 = 6² mod 17
instance : Fact (Nat.Prime 17) := ⟨by norm_num⟩
example : (tonelliShanks 4 1 (3 : ZMod 17) 2) ^ 2 = 2 := by decide

end ErdosPilot.TonelliShanks
