import Levine.RankSevenCores

/-! An extra edge whose cut functional equals the difference of two
marked vertex coordinates has those two vertices as its endpoints.
This identifies all forced edges internal to a connected marked
subgraph, including parallel edges. -/

namespace Levine.RankSeven.Cores

open Anchor CutSpace QuotientBridge GraphReduction

theorem endpoints {n : ℕ} {a b c d : Fin n} (distinct : a≠b)
    (law : ∀ x : Observations n,x a+x b=x c+x d) :
    (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have ha : a=c ∨ a=d := by
    by_contra! neg
    have h := law (vertex a)
    simp only [vertex,if_pos rfl,if_neg distinct,if_neg neg.1,if_neg neg.2,add_zero] at h
    exact one_ne_zero h
  have hb : b=c ∨ b=d := by
    by_contra! neg
    have h := law (vertex b)
    simp only [vertex,if_pos rfl,if_neg distinct.symm,if_neg neg.1,if_neg neg.2,zero_add] at h
    exact one_ne_zero h
  rcases ha with ha|ha <;> rcases hb with hb|hb
  · exact (distinct (ha.trans hb.symm)).elim
  · exact Or.inl ⟨ha,hb⟩
  · exact Or.inr ⟨ha,hb⟩
  · exact (distinct (ha.trans hb.symm)).elim

theorem forced_edge {n r : ℕ} {E : Finset Point} {i j : Point→Fin n} {A B : E→Fin r}
    (p : Placement E i j A B) (v : Point) (distinct : i v≠j v) (u t : Fin r)
    (l : Module.Dual Bit (E→Bit)) (coreValue : ∀ y : Observations r,l (incidence A B y)=y u+y t)
    (constraint : ∀ c∈LinearMap.range (cutMap i j),c v=l (restrictEdges E c)) :
    (i v=p.labels u ∧ j v=p.labels t) ∨ (i v=p.labels t ∧ j v=p.labels u) := by
  apply endpoints distinct
  intro x
  have h := constraint (cutMap i j x) (LinearMap.mem_range_self _ x)
  have eq : restrictEdges E (cutMap i j x)=incidence A B (x ∘ p.labels) := by
    funext b
    change x (i b.val)+x (j b.val)=x (p.labels (A b))+x (p.labels (B b))
    rw [p.first,p.second]
  change cutMap i j x v=_
  simpa only [eq,coreValue,Function.comp_apply] using h

end Levine.RankSeven.Cores
