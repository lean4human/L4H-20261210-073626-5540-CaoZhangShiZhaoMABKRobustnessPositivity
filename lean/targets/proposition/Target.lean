import Mathlib

open Finset

noncomputable def mabkKappa : ℝ := 1 - 1 / Real.sqrt 2

/-- The scalar expression in equation (S57) of arXiv:2608.30851v1. -/
noncomputable def mabkLambda (n : ℕ) (T : Finset (Fin n)) (v : Fin n → ℝ) : ℝ :=
  let c := (1 + Real.sqrt 2) / Real.sqrt 2
  1 + c ^ n * (∏ j : Fin n, v j * (1 - c * v j))
    + Real.sqrt 2 * ((∏ j ∈ T, (1 - c * v j)) * (∏ j ∈ Tᶜ, c * v j)
      + (∏ j ∈ T, c * v j) * (∏ j ∈ Tᶜ, (1 - c * v j)))
    - (Real.sqrt 2 + 1) ^ 2 *
      ((∏ j ∈ T, (1 - v j) ^ 2) * (∏ j ∈ Tᶜ, v j * (2 - v j))
      + (∏ j ∈ T, v j * (2 - v j)) * (∏ j ∈ Tᶜ, (1 - v j) ^ 2))
    + (2 + Real.sqrt 2) *
      ((∏ j ∈ T, (1 - c * v j) * (1 - v j)) *
          (∏ j ∈ Tᶜ, c * v j * Real.sqrt (2 * v j - v j ^ 2))
      + (∏ j ∈ T, c * v j * Real.sqrt (2 * v j - v j ^ 2)) *
          (∏ j ∈ Tᶜ, (1 - c * v j) * (1 - v j)))

def wishpool_target_prop : Prop := ∀ n : ℕ, 6 ≤ n → ∀ T : Finset (Fin n),
  (T.card = 1 ∨ T.card = 2) → ∀ v : Fin n → ℝ,
  (∀ i, 0 ≤ v i ∧ v i ≤ mabkKappa) → 0 ≤ mabkLambda n T v
