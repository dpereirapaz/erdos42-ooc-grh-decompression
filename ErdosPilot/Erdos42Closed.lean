/-
  Option 1 · Closing the Erdős #42 assumption
  ===========================================

  Imports the external Lean proof of Erdős #42 (route B "compact-Cayley",
  Shashi456/erdos-formalizations, based on the argument of H. Sandhu / GPT-5.5 Pro),
  copied in `External/Erdos42RouteB.lean`, and proves that it implies our
  `Erdos42Statement`. The engineering corollary is therefore ASSUMPTION-FREE.
-/
import ErdosPilot.Sidon
import External.Erdos42RouteB

namespace ErdosPilot.Sidon

open Filter

/-- The external statement (Formal Conjectures form, over `Set ℕ`) implies our
`Erdos42Statement` (`Finset ℕ` form). -/
theorem erdos42Statement_holds : Erdos42Statement := by
  classical
  intro M hM
  have hext := (Erdos42.erdos_42_via_cayley.mp trivial) M hM
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp hext
  refine ⟨N₀, fun N hN A hA => ?_⟩
  obtain ⟨hAsub, hAs, hAmax⟩ := hA
  -- translate A (Finset) to the external predicate (Set)
  have hAext : Erdos42.IsMaximalSidonSetIn (A : Set ℕ) N := by
    refine ⟨?_, ?_, ?_⟩
    · intro x hx; exact by simpa using hAsub hx
    · intro a₁ h₁ a₂ h₂ a₃ h₃ a₄ h₄ hs; exact hAs a₁ h₁ a₂ h₂ a₃ h₃ a₄ h₄ hs
    · intro x hx hxA hins
      apply hAmax x (by simpa using hx) (by simpa using hxA)
      intro a₁ h₁ a₂ h₂ a₃ h₃ a₄ h₄ hs
      exact hins (by simpa using h₁) (by simpa using h₂) (by simpa using h₃)
        (by simpa using h₄) hs
  obtain ⟨B, hBsub, hBs, hBcard, hdiff⟩ := hN₀ N hN (A : Set ℕ) hAext
  have hBfin : B.Finite := (Set.finite_Icc 1 N).subset hBsub
  refine ⟨hBfin.toFinset, ?_, ?_, ?_, ?_⟩
  · intro x hx
    simpa using hBsub ((Set.Finite.mem_toFinset hBfin).mp hx)
  · intro a₁ h₁ a₂ h₂ a₃ h₃ a₄ h₄ hs
    simp only [Set.Finite.mem_toFinset] at h₁ h₂ h₃ h₄
    exact hBs h₁ h₂ h₃ h₄ hs
  · rw [← Set.ncard_eq_toFinset_card B hBfin]; exact hBcard
  · simpa using hdiff

/-- **Engineering corollary, no assumptions.** For every weight `M ≥ 1` and every
sufficiently large `N`, against ANY maximal Sidon word `A ⊆ {1,…,N}` there exists
a new word `B` of weight `M` with autocorrelation ≤ 1 and cross-correlation with
`A` ≤ 1 at every integer shift. -/
theorem new_codeword_unconditional (M : ℕ) (hM : 1 ≤ M) :
    ∃ N₀, ∀ N ≥ N₀, ∀ A : Finset ℕ, IsMaximalSidonIn A N →
      ∃ B : Finset ℕ, B ⊆ Finset.Icc 1 N ∧ B.card = M ∧
        (∀ t : ℤ, t ≠ 0 →
          crossCorr (B.image (Nat.cast : ℕ → ℤ)) (B.image (Nat.cast : ℕ → ℤ)) t ≤ 1) ∧
        (∀ t : ℤ,
          crossCorr (A.image (Nat.cast : ℕ → ℤ)) (B.image (Nat.cast : ℕ → ℤ)) t ≤ 1) :=
  erdos42_new_codeword erdos42Statement_holds M hM

end ErdosPilot.Sidon
