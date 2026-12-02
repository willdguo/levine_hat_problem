import Levine.GraphRankOnePhysical
import Levine.GraphRelabel

/-! A rank-one high diagram can be put in one of the concrete incidence
tables by an invertible change of its four formal coordinates. The
physical input hats and their independence are preserved. -/

namespace Levine.GraphRankOne

open Anchor CutSpace QuotientBridge QuotientSymmetry QuotientRankOne GraphReduction
open FiniteGame Finset
open scoped BigOperators Classical

theorem high_records {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v ≠ j v) (hh : GraphRelabel.High i j f)
    (hr : Module.finrank Bit (LinearMap.range (projected i j)) = 1)
    (hm : 2 * (∑ q : LinearMap.range (projected i j), Quotient.leader q.val) <
      7 * (Fintype.card (LinearMap.range (projected i j)) : ℤ)) :
    ∃ (r : Fin 12) (a b : Point → Fin n) (g : Word n → Four →ₗ[Bit] Bit),
      GraphRelabel.High a b g ∧ (∀ v, a v ≠ b v) ∧
      ∃ hats : List (Fin n), hats.Nodup ∧ ∃ tag : Fin n → ℕ,
        hats.map tag ∈ records r ∧
        (∀ k (s : Fin 15), (tag k).testBit s.val =
          (decide (k=a (numbered s)) != decide (k=b (numbered s)))) ∧
        (∀ v, a v ∈ hats ∧ b v ∈ hats) := by
  obtain ⟨w,hw,E,hE⟩ := cover_space _ hr hm
  have listEq : QuotientOrbitData.representatives = List.ofFn representative := by decide
  rw [listEq] at hw
  obtain ⟨r,hrw⟩ := List.mem_ofFn.mp hw
  let c : GraphRelabel.Change := ⟨E.symm,0,false⟩
  have head (a b : Point → Fin n) : c.head a b = a ∘ points E.symm := by
    funext v
    simp [GraphRelabel.Change.head,GraphRelabel.Change.swap,c,member,dot,Function.comp]
  let a := i ∘ points E.symm
  let b := j ∘ points E.symm
  have ha : GraphRelabel.High a b (c.selector f) := by
    simpa only [head,a,b] using GraphRelabel.high_change c i j f hh
  have hdist (v : Point) : a v ≠ b v := hd (points E.symm v)
  refine ⟨r,a,b,c.selector f,ha,hdist,physical_records r a b hdist ?_⟩
  intro k
  have he : projected a b (vertex k) = action E.symm (projected i j (vertex k)) :=
    projected_relabel E.symm i j (vertex k)
  simp only [he]
  rcases (hE (projected i j (vertex k))).mp ⟨vertex k,rfl⟩ with h | h
  · exact Or.inl (by rw [h,map_zero])
  · exact Or.inr (by rw [h,action_inverse,hrw])

end Levine.GraphRankOne
