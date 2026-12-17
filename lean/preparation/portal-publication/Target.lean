import Mathlib

def wishpool_target_prop : Prop :=
  let h : ℕ → ℕ := fun n =>
    sInf {k : ℕ | ∃ G : SimpleGraph (Fin n),
      (∀ S : Finset (Fin n), S.card = 7 →
        ∃ T : Finset (Fin n), T ⊆ S ∧ G.IsNClique 3 T) ∧
      G.cliqueNum = k}
  ∃ c₁ : ℝ, 0 < c₁ ∧
    ∃ c₂ : ℝ, 0 < c₂ ∧
      ∃ A B : ℝ, 0 < A ∧ 0 < B ∧
        ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
          A * Real.rpow (n : ℝ) (1 / 3 + c₁) ≤ (h n : ℝ) ∧
          (h n : ℝ) ≤ B * Real.rpow (n : ℝ) (1 / 2 - c₂)
