/-
  Efficient executable version, PROVEN equal to the verified one.
  `fpow` = binary exponentiation (O(log n) multiplications); we prove `fpow x n = x ^ n`,
  and from there `tonelliShanksFast = tonelliShanks` and `findNonresidueFast = findNonresidue`.
-/
import ErdosPilot.TonelliShanks

namespace ErdosPilot.FastPow

open ErdosPilot.Nonresidue ErdosPilot.TonelliShanks

variable {F : Type*} [CommRing F] [DecidableEq F]

/-- Binary exponentiation. -/
def fpow (x : F) (n : ℕ) : F :=
  if h : n = 0 then 1
  else
    have : n / 2 < n := Nat.div_lt_self (Nat.pos_of_ne_zero h) (by norm_num)
    let r := fpow (x * x) (n / 2)
    if n % 2 = 1 then x * r else r
termination_by n

omit [DecidableEq F] in
theorem fpow_eq (x : F) (n : ℕ) : fpow x n = x ^ n := by
  induction n using Nat.strong_induction_on generalizing x with
  | _ n ih =>
    unfold fpow
    split_ifs with h0 h1
    · simp [h0]
    · have hlt : n / 2 < n := Nat.div_lt_self (Nat.pos_of_ne_zero h0) (by norm_num)
      rw [ih _ hlt, ← sq, ← pow_mul, ← pow_succ']
      congr 1; omega
    · have hlt : n / 2 < n := Nat.div_lt_self (Nat.pos_of_ne_zero h0) (by norm_num)
      rw [ih _ hlt, ← sq, ← pow_mul]
      have h2 : n % 2 = 0 := by omega
      show x ^ (2 * (n / 2)) = x ^ n
      rw [Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h2)]

/-- Tonelli–Shanks loop with `fpow`. -/
def goFast : ℕ → F → F → F → F
  | 0, _, _, r => r
  | k + 1, c, t, r =>
      if fpow t (2 ^ k) = 1 then goFast k (c * c) t r
      else goFast k (c * c) (t * (c * c)) (r * c)

theorem goFast_eq : ∀ (k : ℕ) (c t r : F), goFast k c t r = go k c t r
  | 0, _, _, _ => rfl
  | k + 1, c, t, r => by
      simp only [goFast, go, fpow_eq, ← sq]
      split_ifs <;> exact goFast_eq k _ _ _

def tonelliShanksFast (S Q : ℕ) (z n : F) : F :=
  if n = 0 then 0 else goFast (S - 1) (fpow z Q) (fpow n Q) (fpow n ((Q + 1) / 2))

/-- **The fast version is the verified one.** -/
theorem tonelliShanksFast_eq (S Q : ℕ) (z n : F) :
    tonelliShanksFast S Q z n = tonelliShanks S Q z n := by
  simp only [tonelliShanksFast, tonelliShanks, fpow_eq, goFast_eq]

def eulerTestFast (p a : ℕ) : Bool := decide (fpow (a : ZMod p) (p / 2) = -1)

def findNonresidueFast (p B : ℕ) : Option ℕ := (List.range (B + 1)).find? (eulerTestFast p)

theorem findNonresidueFast_eq (p B : ℕ) : findNonresidueFast p B = findNonresidue p B := by
  have : eulerTestFast p = eulerTest p := by
    funext a; simp [eulerTestFast, eulerTest, fpow_eq]
  simp [findNonresidueFast, findNonresidue, this]

variable {p : ℕ} [Fact p.Prime]

/-- Correctness inherited by the fast version. -/
theorem tonelliShanksFast_correct {S Q : ℕ} (hS : 1 ≤ S) (hQ : Odd Q)
    (hpq : p - 1 = 2 ^ S * Q) {z n : ZMod p} (hz : ¬ IsSquare z) (hn : IsSquare n) :
    (tonelliShanksFast S Q z n) ^ 2 = n := by
  rw [tonelliShanksFast_eq]; exact tonelliShanks_correct hS hQ hpq hz hn

theorem findNonresidueFast_sound (hp2 : p ≠ 2) {B a : ℕ}
    (h : findNonresidueFast p B = some a) : a ≤ B ∧ ¬ IsSquare ((a : ℕ) : ZMod p) := by
  rw [findNonresidueFast_eq] at h; exact findNonresidue_sound hp2 h

end ErdosPilot.FastPow
