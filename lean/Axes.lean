module
public import Conjectures.ErdosPinnedDistances

@[expose] public section


/- A parity version of Feng et al., arXiv:2601.22401v3, Theorem 3.
   The two axes carry nonzero even and odd integers, respectively. -/
open Finset ErdosPinnedDistances
noncomputable section
open Classical
namespace JSP530
def X (t : ℝ) : Plane := !₂[t,0]
def Y (t : ℝ) : Plane := !₂[0,t]
def progression (m k : ℕ) := (range m).image fun (i : ℕ) => (2 * (i : ℝ) + k)
def signed (S : Finset ℝ) := S ∪ S.image Neg.neg
def A (m : ℕ) := signed (progression m 2)
def B (m : ℕ) := signed (progression m 1)

lemma pos {m k : ℕ} (hk : 0 < k) {a : ℝ} (ha : a ∈ progression m k) : 0 < a := by
  obtain ⟨i,_,rfl⟩ := mem_image.mp ha
  positivity

lemma progCard (m k : ℕ) : (progression m k).card = m := by
  unfold progression
  rw [card_image_of_injective, card_range]
  intro i j h
  dsimp at h
  exact_mod_cast (show (i : ℝ) = j by linarith)

lemma signedCard (m k : ℕ) (hk : 0 < k) : (signed (progression m k)).card = 2*m := by
  unfold signed
  rw [card_union_of_disjoint, card_image_of_injective _ neg_injective, progCard, two_mul]
  rw [disjoint_left]
  intro x hx hy
  obtain ⟨y,hpy,rfl⟩ := mem_image.mp hy
  linarith [pos hk hx, pos hk hpy]

lemma xParity {m : ℕ} {x : ℝ} (hx : x ∈ A m) : ∃ i : ℤ, x = 2*i := by
  rcases mem_union.mp hx with h | h
  · obtain ⟨i,_,rfl⟩ := mem_image.mp h
    exact ⟨i+1, by push_cast; ring⟩
  · obtain ⟨x,hpx,rfl⟩ := mem_image.mp h
    obtain ⟨i,_,rfl⟩ := mem_image.mp hpx
    exact ⟨-(i:ℤ)-1, by push_cast; ring⟩

lemma yParity {m : ℕ} {y : ℝ} (hy : y ∈ B m) : ∃ i : ℤ, y = 2*i+1 := by
  rcases mem_union.mp hy with h | h
  · obtain ⟨i,_,rfl⟩ := mem_image.mp h
    exact ⟨i, by push_cast; rfl⟩
  · obtain ⟨y,hpy,rfl⟩ := mem_image.mp h
    obtain ⟨i,_,rfl⟩ := mem_image.mp hpy
    exact ⟨-(i:ℤ)-1, by push_cast; ring⟩

lemma xInj : Function.Injective X := by
  intro x y h
  simpa [X] using congrArg (fun p : Plane => p 0) h

lemma yInj : Function.Injective Y := by
  intro x y h
  simpa [Y] using congrArg (fun p : Plane => p 1) h

lemma disj (m n : ℕ) : Disjoint ((A m).image X) ((B n).image Y) := by
  rw [disjoint_left]
  intro p hp hq
  obtain ⟨x,_,rfl⟩ := mem_image.mp hp
  obtain ⟨y,hy,h⟩ := mem_image.mp hq
  have hz : y = 0 := by simpa [X,Y] using congrArg (fun p : Plane => p 1) h
  obtain ⟨i,rfl⟩ := yParity hy
  have : 2*i+1 = 0 := by exact_mod_cast hz
  omega

lemma dx (p : Plane) (x : ℝ) :
    dist p (X x) ^ 2 = (p 0 - x)^2 + (p 1)^2 := by
  simp [EuclideanSpace.dist_sq_eq, Fin.sum_univ_two, X, Real.dist_eq]

lemma dy (p : Plane) (y : ℝ) :
    dist p (Y y) ^ 2 = (p 1 - y)^2 + (p 0)^2 := by
  simp [EuclideanSpace.dist_sq_eq, Fin.sum_univ_two, Y, Real.dist_eq, add_comm]

lemma roots (S : Finset ℝ) (u v : ℝ) (h : ∀ x ∈ S, x^2 - 2*u*x + v = 0)
    (hs : 1 < S.card) : S.card ≤ 2 ∧ ∃ x ∈ S, ∃ y ∈ S, x*y = v := by
  obtain ⟨x,hx,y,hy,hne⟩ := one_lt_card.mp hs
  have step : ∀ z ∈ S, (x-z)*(x+z-2*u) = 0 := by
    intro z hz
    linarith [h x hx,h z hz]
  have eq := (mul_eq_zero.mp (step y hy)).resolve_left (sub_ne_zero.mpr hne)
  refine ⟨le_trans (card_le_card (t := {x,y}) ?_) card_le_two, x,hx,y,hy,?_⟩
  · intro z hz
    simp only [mem_insert, mem_singleton]
    rcases mul_eq_zero.mp (step z hz) with h'|h'
    · left; linarith
    · right; linarith
  · linear_combination x * eq - h x hx

lemma cap (m n : ℕ) : NoFourCocircular ((A m).image X ∪ (B n).image Y) := by
  intro p r
  let S := (A m).filter fun x => dist p (X x) = r
  let T := (B n).filter fun y => dist p (Y y) = r
  let v := (p 0)^2 + (p 1)^2 - r^2
  have sx := roots S (p 0) v (by
    intro x hx
    have h := dx p x
    rw [(mem_filter.mp hx).2] at h
    dsimp [v]
    linarith)
  have sy := roots T (p 1) v (by
    intro y hy
    have h := dy p y
    rw [(mem_filter.mp hy).2] at h
    dsimp [v]
    linarith)
  have sub : ((A m).image X ∪ (B n).image Y).filter (fun a => dist p a = r) ⊆ S.image X ∪ T.image Y := by
    intro a ha
    obtain ⟨ha,he⟩ := mem_filter.mp ha
    rcases mem_union.mp ha with h|h
    · obtain ⟨x,hx,rfl⟩ := mem_image.mp h
      exact mem_union_left _ (mem_image_of_mem X (mem_filter.mpr ⟨hx,he⟩ : x ∈ S))
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      exact mem_union_right _ (mem_image_of_mem Y (mem_filter.mpr ⟨hy,he⟩ : y ∈ T))
  apply le_trans (card_le_card sub)
  apply le_trans (card_union_le _ _)
  apply le_trans (Nat.add_le_add card_image_le card_image_le)
  by_contra! bad
  have hs : 1 < S.card := by by_contra! h; have := (sy (by omega)).1; omega
  have ht : 1 < T.card := by have := (sx hs).1; omega
  obtain ⟨a,ha,b,hb,hab⟩ := (sx hs).2
  obtain ⟨c,hc,d,hd,hcd⟩ := (sy ht).2
  obtain ⟨i,rfl⟩ := xParity (mem_filter.mp ha).1
  obtain ⟨j,rfl⟩ := xParity (mem_filter.mp hb).1
  obtain ⟨k,rfl⟩ := yParity (mem_filter.mp hc).1
  obtain ⟨l,rfl⟩ := yParity (mem_filter.mp hd).1
  have he : 2*i*(2*j) = (2*k+1)*(2*l+1) := by exact_mod_cast hab.trans hcd.symm
  ring_nf at he
  omega

lemma cross (m k : ℕ) (f : ℝ → Plane) (p : Plane)
    (h : ∀ a, dist p (f (-a)) = dist p (f a)) :
    (((signed (progression m k)).image f).image (dist p)).card ≤ m := by
  rw [image_image]
  apply le_trans (b := ((progression m k).image (dist p ∘ f)).card)
  · apply card_le_card
    intro t ht
    obtain ⟨x,hx,rfl⟩ := mem_image.mp ht
    rcases mem_union.mp hx with hx|hx
    · exact mem_image_of_mem _ hx
    obtain ⟨a,ha,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨a,ha,(h a).symm⟩
  · exact card_image_le.trans (progCard m k).le

lemma pinBound {m : ℕ} {s t : Finset Plane} {p : Plane} (hp : p ∈ s)
    (ht : (t.image (dist p)).card ≤ m) :
    pinnedCount (s ∪ t) p < s.card + m := by
  unfold pinnedCount radii
  rw [erase_union_distrib, image_union]
  apply lt_of_le_of_lt (card_union_le _ _)
  have h := card_image_le (s := s.erase p) (f := dist p)
  have hh := (card_le_card (image_mono (f := dist p) (erase_subset p t))).trans ht
  rw [card_erase_of_mem hp] at h
  have := card_pos.mpr ⟨p,hp⟩
  omega

/-- A parity construction for every size with strict upper bound 3n/4. -/
theorem upper (n : ℕ) : ∃ P : Finset Plane, P.card = n ∧ NoFourCocircular P ∧
    ∀ p ∈ P, 4 * pinnedCount P p < 3*n := by
  let a := (n+1)/2
  let b := n/2
  let m := (a+1)/2
  let k := (b+1)/2
  obtain ⟨S,hS,hsc⟩ := exists_subset_card_eq (s := (A m).image X) (n := a) (by
    rw [card_image_of_injective _ xInj, A, signedCard m 2 (by decide)]
    omega)
  obtain ⟨T,hT,htc⟩ := exists_subset_card_eq (s := (B k).image Y) (n := b) (by
    rw [card_image_of_injective _ yInj, B, signedCard k 1 (by decide)]
    omega)
  refine ⟨S ∪ T, ?_, ?_, ?_⟩
  · rw [card_union_of_disjoint ((disj m k).mono hS hT)]
    omega
  · intro c r
    exact (card_le_card (filter_subset_filter _ (union_subset_union hS hT))).trans (cap m k c r)
  intro p hp
  rcases mem_union.mp hp with h|h
  · have hc : (T.image (dist p)).card ≤ k := by
      apply le_trans (card_le_card (image_mono (dist p) hT))
      obtain ⟨x,_,rfl⟩ := mem_image.mp (hS h)
      apply cross
      intro z
      apply (sq_eq_sq₀ dist_nonneg dist_nonneg).mp
      rw [dy, dy]
      simp [X]
    have := pinBound h hc
    omega
  · have hc : (S.image (dist p)).card ≤ m := by
      apply le_trans (card_le_card (image_mono (dist p) hS))
      obtain ⟨y,_,rfl⟩ := mem_image.mp (hT h)
      apply cross
      intro z
      apply (sq_eq_sq₀ dist_nonneg dist_nonneg).mp
      rw [dx, dx]
      simp [Y]
    rw [union_comm]
    have := pinBound h hc
    omega

end JSP530
