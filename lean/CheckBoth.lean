module
public import Solution

@[expose] public section


/- Standalone statement check. From the prepared lean/ directory, run
   lake env lean -DwarningAsError=true /path/to/CheckBoth.lean -/
open Filter EuclideanGeometry
open Classical
namespace CheckBoth

abbrev Plane := EuclideanSpace ℝ (Fin 2)

def Allowed (P : Finset Plane) : Prop :=
  ∀ S : Set Plane, S ⊆ (P : Set Plane) → S.ncard = 4 → ¬Cospherical S

noncomputable def count (P : Finset Plane) (x : Plane) : ℕ :=
  ((P.erase x).image (fun y => dist y x)).card

def NearOne : Prop :=
  ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset Plane,
    P.card = n → Allowed P → ∃ x ∈ P, (1 - ε) * (n : ℝ) < count P x

def PositiveGap : Prop :=
  ∃ c > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset Plane,
    P.card = n → Allowed P → ∃ x ∈ P, (1 / 3 + c) * (n : ℝ) < count P x

theorem both : (¬ NearOne) ∧ PositiveGap := JSP530.erdos654
theorem part_i : ¬ NearOne := both.1
theorem part_ii : PositiveGap := both.2

#print axioms part_i
#print axioms part_ii
#print axioms both
end CheckBoth
