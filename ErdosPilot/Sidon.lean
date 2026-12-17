/-
  Pilot · Option 1 — Erdős #42 (Sidon sets) → low-correlation codes
  =================================================================

  Bridge theorem: the combinatorial condition of Erdős #42,
      (A − A) ∩ (B − B) = {0},
  implies that two codewords (sets of "pulse" positions) have
  cross-correlation ≤ 1 for EVERY shift. If additionally each word is a
  Sidon set, its out-of-phase autocorrelation is ≤ 1.

  This is exactly the condition of an optical orthogonal code (OOC) with
  λ_a = λ_c = 1, of frequency-hopping sequences with no double collisions, and
  of "no 4-cycles" in difference-based LDPC constructions.

  Everything is proven in an arbitrary abelian group G, so it covers both
  the aperiodic case (G = ℤ) and the cyclic/periodic case (G = ZMod n).
-/
import Mathlib

namespace ErdosPilot.Sidon

open Finset
open scoped Pointwise

/-- Sidon set, in the usual additive form (valid in ℕ, ℤ, ZMod n…). -/
def IsSidon {H : Type*} [Add H] (A : Finset H) : Prop :=
  ∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ b₁ ∈ A, ∀ b₂ ∈ A,
    a₁ + a₂ = b₁ + b₂ → (a₁ = b₁ ∧ a₂ = b₂) ∨ (a₁ = b₂ ∧ a₂ = b₁)

section General

variable {G : Type*} [AddCommGroup G] [DecidableEq G]

/-- (Hamming) correlation between word `A` and word `B` shifted by `t`:
the number of pulses that coincide. -/
def crossCorr (A B : Finset G) (t : G) : ℕ := (A ∩ B.image (· + t)).card

/-- `(A − A) ∩ (B − B) = {0}` written element-wise. -/
def NoSharedDiff (A B : Finset G) : Prop :=
  ∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ b₁ ∈ B, ∀ b₂ ∈ B, a₁ - a₂ = b₁ - b₂ → a₁ = a₂

omit [DecidableEq G] in
/-- The set form of the Erdős #42 condition is equivalent to the element-wise one. -/
theorem noSharedDiff_iff (A B : Finset G) :
    NoSharedDiff A B ↔
      ((A : Set G) - (A : Set G)) ∩ ((B : Set G) - (B : Set G)) ⊆ {0} := by
  constructor
  · rintro h x ⟨⟨a₁, ha₁, a₂, ha₂, rfl⟩, ⟨b₁, hb₁, b₂, hb₂, hb⟩⟩
    have := h a₁ ha₁ a₂ ha₂ b₁ hb₁ b₂ hb₂ hb.symm
    simp [this]
  · intro h a₁ ha₁ a₂ ha₂ b₁ hb₁ b₂ hb₂ hab
    have hx : a₁ - a₂ ∈ ((A : Set G) - (A : Set G)) ∩ ((B : Set G) - (B : Set G)) :=
      ⟨⟨a₁, ha₁, a₂, ha₂, rfl⟩, ⟨b₁, hb₁, b₂, hb₂, hab.symm⟩⟩
    have := h hx
    simpa [sub_eq_zero] using this

/-- **Bridge theorem (cross-correlation).** If `A` and `B` share no nonzero
differences, then for any shift `t` they overlap in at most one pulse. -/
theorem crossCorr_le_one {A B : Finset G} (h : NoSharedDiff A B) (t : G) :
    crossCorr A B t ≤ 1 := by
  unfold crossCorr
  rw [Finset.card_le_one]
  intro x hx y hy
  simp only [Finset.mem_inter, Finset.mem_image] at hx hy
  obtain ⟨hxA, b₁, hb₁, rfl⟩ := hx
  obtain ⟨hyA, b₂, hb₂, rfl⟩ := hy
  exact h _ hxA _ hyA b₁ hb₁ b₂ hb₂ (by abel)

/-- **Autocorrelation.** A Sidon word overlaps its own nontrivial shift
in at most one pulse. -/
theorem autoCorr_le_one {A : Finset G} (h : IsSidon A) {t : G} (ht : t ≠ 0) :
    crossCorr A A t ≤ 1 := by
  unfold crossCorr
  rw [Finset.card_le_one]
  intro x hx y hy
  simp only [Finset.mem_inter, Finset.mem_image] at hx hy
  obtain ⟨hxA, a, ha, rfl⟩ := hx
  obtain ⟨hyA, b, hb, rfl⟩ := hy
  rcases h (a + t) hxA b hb (b + t) hyA a ha (by abel) with ⟨h1, _⟩ | ⟨h1, _⟩
  · exact h1
  · exact absurd (by simpa using h1) ht

/-- A code (a family of words) is an OOC with λ = 1 if every word is Sidon and
each distinct pair shares no differences. -/
def IsOOC1 (C : Finset (Finset G)) : Prop :=
  (∀ A ∈ C, IsSidon A) ∧ ∀ A ∈ C, ∀ B ∈ C, A ≠ B → NoSharedDiff A B

/-- Design guarantee of an OOC λ = 1: autocorrelation and cross-correlation ≤ 1. -/
theorem IsOOC1.correlation_le_one {C : Finset (Finset G)} (hC : IsOOC1 C) :
    (∀ A ∈ C, ∀ t, t ≠ 0 → crossCorr A A t ≤ 1) ∧
    (∀ A ∈ C, ∀ B ∈ C, A ≠ B → ∀ t, crossCorr A B t ≤ 1) :=
  ⟨fun A hA _ ht => autoCorr_le_one (hC.1 A hA) ht,
   fun A hA B hB hAB t => crossCorr_le_one (hC.2 A hA B hB hAB) t⟩

omit [DecidableEq G] in
/-- `NoSharedDiff` is symmetric. -/
theorem NoSharedDiff.symm {A B : Finset G} (h : NoSharedDiff A B) : NoSharedDiff B A := by
  intro b₁ hb₁ b₂ hb₂ a₁ ha₁ a₂ ha₂ hab
  have := h a₁ ha₁ a₂ ha₂ b₁ hb₁ b₂ hb₂ hab.symm
  rw [this, sub_self] at hab
  exact sub_eq_zero.mp hab

/-- **Code extension.** If the new word `B` is Sidon and shares no differences
with any existing word, the extended code is still an OOC λ = 1.
This is how Erdős #42 is used in practice: "one more user always fits". -/
theorem IsOOC1.insert {C : Finset (Finset G)} (hC : IsOOC1 C) {B : Finset G}
    (hB : IsSidon B) (hnew : ∀ A ∈ C, NoSharedDiff A B) : IsOOC1 (insert B C) := by
  refine ⟨?_, ?_⟩
  · intro A hA
    rcases Finset.mem_insert.mp hA with rfl | hA
    · exact hB
    · exact hC.1 A hA
  · intro A hA A' hA' hne
    rcases Finset.mem_insert.mp hA with h1 | h1 <;>
      rcases Finset.mem_insert.mp hA' with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · rw [h1]; exact (hnew A' h2).symm
    · rw [h2]; exact hnew A h1
    · exact hC.2 A h1 A' h2 hne

end General

/-! ## Transfer from the Erdős #42 statement (over ℕ) to the coding model (ℤ) -/

section Nat

/-- Differences with truncated ℕ subtraction, as in the Formal Conjectures statement. -/
theorem noSharedDiff_of_nat {A B : Finset ℕ}
    (h : ((A : Set ℕ) - (A : Set ℕ)) ∩ ((B : Set ℕ) - (B : Set ℕ)) = {0}) :
    NoSharedDiff (A.image (Nat.cast : ℕ → ℤ)) (B.image (Nat.cast : ℕ → ℤ)) := by
  have key : ∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ b₁ ∈ B, ∀ b₂ ∈ B, a₂ < a₁ →
      (a₁ : ℤ) - a₂ = (b₁ : ℤ) - b₂ → False := by
    intro a₁ ha₁ a₂ ha₂ b₁ hb₁ b₂ hb₂ hlt hab
    have hmem : a₁ - a₂ ∈ ((A : Set ℕ) - (A : Set ℕ)) ∩ ((B : Set ℕ) - (B : Set ℕ)) :=
      ⟨⟨a₁, ha₁, a₂, ha₂, rfl⟩, ⟨b₁, hb₁, b₂, hb₂, show b₁ - b₂ = a₁ - a₂ by omega⟩⟩
    rw [h] at hmem
    simp at hmem
    omega
  intro x₁ hx₁ x₂ hx₂ y₁ hy₁ y₂ hy₂ hxy
  simp only [Finset.mem_image] at hx₁ hx₂ hy₁ hy₂
  obtain ⟨a₁, ha₁, rfl⟩ := hx₁
  obtain ⟨a₂, ha₂, rfl⟩ := hx₂
  obtain ⟨b₁, hb₁, rfl⟩ := hy₁
  obtain ⟨b₂, hb₂, rfl⟩ := hy₂
  rcases lt_trichotomy a₁ a₂ with hlt | heq | hgt
  · exact (key a₂ ha₂ a₁ ha₁ b₂ hb₂ b₁ hb₁ hlt (by linarith)).elim
  · simp [heq]
  · exact (key a₁ ha₁ a₂ ha₂ b₁ hb₁ b₂ hb₂ hgt hxy).elim

/-- Sidon (additive form) is preserved when passing from ℕ to ℤ. -/
theorem isSidon_cast {A : Finset ℕ} (h : IsSidon A) :
    IsSidon (A.image (Nat.cast : ℕ → ℤ)) := by
  intro x₁ hx₁ x₂ hx₂ y₁ hy₁ y₂ hy₂ hs
  simp only [Finset.mem_image] at hx₁ hx₂ hy₁ hy₂
  obtain ⟨a₁, ha₁, rfl⟩ := hx₁
  obtain ⟨a₂, ha₂, rfl⟩ := hx₂
  obtain ⟨b₁, hb₁, rfl⟩ := hy₁
  obtain ⟨b₂, hb₂, rfl⟩ := hy₂
  have hs' : a₁ + a₂ = b₁ + b₂ := by exact_mod_cast hs
  rcases h a₁ ha₁ a₂ ha₂ b₁ hb₁ b₂ hb₂ hs' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨by rw [h1], by rw [h2]⟩
  · exact Or.inr ⟨by rw [h1], by rw [h2]⟩

/-- Maximal Sidon set in `{1,…,N}` (same notion as in Formal Conjectures, with `Finset`). -/
def IsMaximalSidonIn (A : Finset ℕ) (N : ℕ) : Prop :=
  A ⊆ Finset.Icc 1 N ∧ IsSidon A ∧
    ∀ x ∈ Finset.Icc 1 N, x ∉ A → ¬ IsSidon (insert x A)

/-- Statement of Erdős #42 (`Finset` version). Solved by GPT-5.5 Pro (prompt by
H. Sandhu); its Lean proof is linked from Formal Conjectures. Here it is used as an
explicit ASSUMPTION: this file does not rebuild that proof. -/
def Erdos42Statement : Prop :=
  ∀ M ≥ 1, ∃ N₀, ∀ N ≥ N₀, ∀ A : Finset ℕ, IsMaximalSidonIn A N →
    ∃ B : Finset ℕ, B ⊆ Finset.Icc 1 N ∧ IsSidon B ∧ B.card = M ∧
      ((A : Set ℕ) - (A : Set ℕ)) ∩ ((B : Set ℕ) - (B : Set ℕ)) = {0}

/-- **Engineering corollary.** Given Erdős #42: for any word size `M` and `N`
sufficiently large, against ANY maximal Sidon word `A` (a "full" design to which
no more pulses can be added) there exists a new word `B` of weight `M`, in the same
range of positions, with autocorrelation ≤ 1 and cross-correlation with `A` ≤ 1
at every integer shift. -/
theorem erdos42_new_codeword (H : Erdos42Statement) (M : ℕ) (hM : 1 ≤ M) :
    ∃ N₀, ∀ N ≥ N₀, ∀ A : Finset ℕ, IsMaximalSidonIn A N →
      ∃ B : Finset ℕ, B ⊆ Finset.Icc 1 N ∧ B.card = M ∧
        (∀ t : ℤ, t ≠ 0 →
          crossCorr (B.image (Nat.cast : ℕ → ℤ)) (B.image (Nat.cast : ℕ → ℤ)) t ≤ 1) ∧
        (∀ t : ℤ,
          crossCorr (A.image (Nat.cast : ℕ → ℤ)) (B.image (Nat.cast : ℕ → ℤ)) t ≤ 1) := by
  obtain ⟨N₀, hN₀⟩ := H M hM
  refine ⟨N₀, fun N hN A hA => ?_⟩
  obtain ⟨B, hBsub, hBs, hBcard, hdiff⟩ := hN₀ N hN A hA
  exact ⟨B, hBsub, hBcard, fun t ht => autoCorr_le_one (isSidon_cast hBs) ht,
    fun t => crossCorr_le_one (noSharedDiff_of_nat hdiff) t⟩

end Nat

/-! ## Checks on a concrete example (optimal Golomb ruler of order 5) -/

/-- {0,1,4,9,11} is an optimal Golomb ruler of length 11 (Wikipedia, OGR table). -/
example : IsSidon ({0, 1, 4, 9, 11} : Finset ℤ) := by
  unfold IsSidon
  decide

/-- Its cross-correlation with {0,2,7,8,11}... is NOT ≤ 1 in general: they share the
difference 11. The Erdős #42 condition is what rules this out. -/
example : ¬ NoSharedDiff ({0, 1, 4, 9, 11} : Finset ℤ) ({0, 2, 7, 8, 11} : Finset ℤ) := by
  unfold NoSharedDiff
  decide

end ErdosPilot.Sidon
