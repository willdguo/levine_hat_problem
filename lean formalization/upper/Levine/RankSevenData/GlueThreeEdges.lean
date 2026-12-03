import Levine.RankSevenData.GlueParity

/-! Take three exterior edges whose sum annihilates all new vertex stars.
If two edges have one old endpoint each and the third joins two new vertices,
the latter edge must join the new endpoints of the former two. -/

namespace Levine.RankSeven.GlueThreeEdges

open Anchor Quotient GraphicMinor RankEight.Fourier

def Ends {n : ℕ} (a b c d : Fin n) := (a,b) = (c,d) ∨ (a,b) = (d,c)

private def indicator {n : ℕ} (x y : Fin n) : Bit := if x = y then 1 else 0

private theorem incidence {t n : ℕ} (p q : Fin t → Fin n) (i : Fin t) (a b : Fin n)
    (edge : Ends (p i) (q i) a b) (x : Fin n) :
    GlueParity.star p q x i = indicator x a + indicator x b := by
  rcases edge with left | right
  · obtain ⟨l,r⟩ := Prod.mk.inj left
    simp only [GlueParity.star, indicator, l, r]
  · obtain ⟨l,r⟩ := Prod.mk.inj right
    simp only [GlueParity.star, indicator, l, r, add_comm]

private theorem endpoints {n : ℕ} (O : Finset (Fin n)) (a b x y : Fin n)
    (different : x ≠ y) (xo : x ∉ O) (yo : y ∉ O)
    (sum : ∀ v, v ∉ O → indicator v a + indicator v b + (indicator v x + indicator v y) = 0) :
    Ends a b x y := by
  have atX := sum x xo
  have atY := sum y yo
  have reachX : x = a ∨ x = b := by
    by_contra! miss
    simp [indicator, miss.1, miss.2, different] at atX
  have reachY : y = a ∨ y = b := by
    by_contra! miss
    simp [indicator, miss.1, miss.2, different.symm] at atY
  rcases reachX with hx|hx <;> rcases reachY with hy|hy
  · exact (different (hx.trans hy.symm)).elim
  · exact Or.inl (Prod.ext hx.symm hy.symm)
  · exact Or.inr (Prod.ext hy.symm hx.symm)
  · exact (different (hx.trans hy.symm)).elim

theorem path {t n : ℕ} (p q : Fin t → Fin n) (O : Finset (Fin n))
    (i j k : Fin t) (old₁ old₂ a b x y : Fin n)
    (left : Ends (p i) (q i) old₁ a) (right : Ends (p j) (q j) old₂ b)
    (middle : Ends (p k) (q k) x y) (different : x ≠ y)
    (old₁_mem : old₁ ∈ O) (old₂_mem : old₂ ∈ O) (xo : x ∉ O) (yo : y ∉ O)
    (word : coordinate i + coordinate j + coordinate k ∈ GlueParity.projected p q O) :
    Ends a b x y := by
  apply endpoints O a b x y different xo yo
  intro v outside
  have empty := word v outside
  have first : v ≠ old₁ := fun same => outside (same ▸ old₁_mem)
  have second : v ≠ old₂ := fun same => outside (same ▸ old₂_mem)
  rw [map_add,map_add,pairing_coordinate,pairing_coordinate,pairing_coordinate,
    incidence p q i _ _ left, incidence p q j _ _ right, incidence p q k _ _ middle] at empty
  simpa only [indicator,if_neg first,if_neg second,zero_add] using empty

end Levine.RankSeven.GlueThreeEdges
