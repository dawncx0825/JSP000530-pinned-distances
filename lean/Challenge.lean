module
public import Mathlib

@[expose] public section
open Filter EuclideanGeometry Classical

/-- Erdős 654, both parts. For finite sets in the Euclidean plane with no
four points on a circle, a pin seeing almost all distances need not exist.
A pin beating one third by a fixed positive proportion always exists
for sufficiently large sets. Collinear points are allowed. -/
theorem Erdos654.both :
    (¬ ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset (EuclideanSpace ℝ (Fin 2)),
      P.card = n →
      (∀ T : Set (EuclideanSpace ℝ (Fin 2)), T ⊆ (P : Set _) → T.ncard = 4 → ¬Cospherical T) →
      ∃ x ∈ P, (1 - ε) * (n : ℝ) < (((P.erase x).image fun y => dist y x).card : ℝ)) ∧
    (∃ c > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset (EuclideanSpace ℝ (Fin 2)),
      P.card = n →
      (∀ T : Set (EuclideanSpace ℝ (Fin 2)), T ⊆ (P : Set _) → T.ncard = 4 → ¬Cospherical T) →
      ∃ x ∈ P, (1 / 3 + c) * (n : ℝ) < (((P.erase x).image fun y => dist y x).card : ℝ)) := by sorry
