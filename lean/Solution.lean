module
public import Axes
public import Conjectures.ErdosPinnedDistanceTheorem
public import Mathlib.Geometry.Euclidean.Sphere.Basic

@[expose] public section


/- Both questions of Erdős 654. The external positive-gap theorem is due to
   the Solved Conjectures project, pinned in prepare.py.
   The geometric predicates below follow Formal Conjectures, Erdős problem 654. -/
open Filter Finset EuclideanGeometry ErdosPinnedDistances
noncomputable section
open Classical
namespace JSP530

def Admissible (P : Finset Plane) : Prop :=
  ∀ T : Set Plane, T ⊆ (P : Set Plane) → T.ncard = 4 → ¬Cospherical T

def D (P : Finset Plane) (x : Plane) := ((P.erase x).image fun y => dist y x).card

lemma eqD (P : Finset Plane) (x : Plane) : D P x = pinnedCount P x := by
  unfold D pinnedCount radii
  simp_rw [dist_comm _ x]

lemma cap_iff (P : Finset Plane) : Admissible P ↔ NoFourCocircular P := by
  constructor
  · intro h c r
    by_contra! hbad
    obtain ⟨S,hS,hs⟩ := exists_subset_card_eq (s := P.filter (fun x => dist c x = r))
      (n := 4) (by omega)
    have sub : (S : Set Plane) ⊆ P := fun _ hx => (mem_filter.mp (hS hx)).1
    exact h S sub (by simpa using hs)
      ⟨c,r,fun x hx => (dist_comm _ _).trans (mem_filter.mp (hS hx)).2⟩
  · rintro h T sub size ⟨c,r,ht⟩
    have small : T ⊆ (↑(P.filter (fun x => dist c x = r)) : Set Plane) := by
      intro y hy
      exact mem_filter.mpr ⟨sub hy,(dist_comm _ _).trans (ht y hy)⟩
    have bd := Set.ncard_le_ncard small (finite_toSet _)
    rw [size, Set.ncard_coe_finset] at bd
    exact (by decide : ¬4 ≤ 3) (bd.trans (h c r))

theorem every_size (n : ℕ) : ∃ P : Finset Plane, P.card = n ∧ Admissible P ∧
    ∀ x ∈ P, (D P x : ℝ) < (3/4:ℝ)*n := by
  obtain ⟨P,hp,hc,hs⟩ := upper n
  refine ⟨P,hp,(cap_iff P).mpr hc,fun x hx => ?_⟩
  rw [eqD]
  have h : 4 * (pinnedCount P x : ℝ) < 3*n := by exact_mod_cast hs x hx
  linarith

theorem negative :
    ¬ ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset Plane, P.card = n → Admissible P →
      ∃ x ∈ P, (1 - ε) * (n : ℝ) < (D P x : ℝ) := by
  intro h
  obtain ⟨n,hn⟩ := (h (1/4) (by norm_num)).exists
  obtain ⟨P,hp,hc,hs⟩ := every_size n
  obtain ⟨x,hx,hb⟩ := hn P hp hc
  linarith [hs x hx]

/-- The global defect is quadratic, and a positive fraction of pins
beat one third by a uniform positive proportion. -/
theorem density :
    ∃ c > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset Plane, P.card = n → Admissible P →
      c * (n : ℝ)^2 < classCount P 1 + classCount P 2 ∧
      c * n < ((P.filter fun x => (1/3+c) * (n:ℝ) < D P x).card : ℝ) := by
  obtain ⟨η,N,hη,h⟩ := erdos_654_one_third
  refine ⟨η/2,by positivity,eventually_atTop.mpr ⟨N,?_⟩⟩
  rintro _ hn P rfl hP
  have capP := (cap_iff P).mp hP
  have big := (h P hn capP).1
  have nn : 0 ≤ (P.card : ℝ) := by positivity
  constructor
  · have slack := noFour_slack_identity capP
    unfold totalCount pairMass at slack
    have h₂ : 0 ≤ classCount P 2 := by unfold classCount; positivity
    have h₃ : 0 ≤ η * (P.card : ℝ)^2 := by positivity
    linarith
  let t := (1/3+η/2) * (P.card:ℝ)
  let G := P.filter fun x => t < D P x
  have ub : (∑ x ∈ P, (pinnedCount P x : ℝ)) ≤
      ∑ x ∈ P, (t + if t < D P x then (P.card : ℝ) else 0) := by
    apply sum_le_sum
    intro x _
    split
    · have bd : pinnedCount P x ≤ P.card :=
        card_image_le.trans (card_le_card (erase_subset x P))
      exact le_add_of_nonneg_of_le (by unfold t; positivity) (by exact_mod_cast bd)
    · rw [← eqD, add_zero]
      exact le_of_not_gt (by assumption)
  rw [sum_add_distrib, ← sum_filter, sum_const, sum_const, nsmul_eq_mul, nsmul_eq_mul] at ub
  change _ ≤ (P.card : ℝ) * t + (G.card : ℝ) * P.card at ub
  change η/2 * (P.card:ℝ) < G.card
  by_contra! bad
  have mul := mul_le_mul_of_nonneg_right bad nn
  unfold t at ub
  linarith

theorem erdos654 :
    (¬ ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset Plane, P.card = n → Admissible P →
      ∃ x ∈ P, (1 - ε) * (n : ℝ) < (D P x : ℝ)) ∧
    (∃ c > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ P : Finset Plane, P.card = n → Admissible P →
      ∃ x ∈ P, (1/3+c) * (n : ℝ) < (D P x : ℝ)) := by
  refine ⟨negative,?_⟩
  obtain ⟨c,hc,hd⟩ := density
  refine ⟨c,hc,?_⟩
  filter_upwards [hd] with n hn
  intro P size good
  have hp := (hn P size good).2
  have pos := lt_of_le_of_lt (show (0:ℝ) ≤ c*n by positivity) hp
  obtain ⟨x,hx⟩ := card_pos.mp (by exact_mod_cast pos :
    0 < (P.filter fun x => (1/3+c)*(n : ℝ) < D P x).card)
  exact ⟨x,mem_filter.mp hx⟩

end JSP530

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
      ∃ x ∈ P, (1 / 3 + c) * (n : ℝ) < (((P.erase x).image fun y => dist y x).card : ℝ)) := JSP530.erdos654
