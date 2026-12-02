import Levine.FiniteProducts
import Levine.OrderedProduct

/-! The product price search may use distinct endpoints for each of
the eight arrows. This statement includes ties in the original hat
strategy and any coincidences between different arrows. -/

namespace Levine.CorePrices

open Anchor CutSpace FiniteGame GraphRelabel OldProfile SevenProduct Terminal
open scoped BigOperators Classical

def DistinctPairChecks (allowed : Fin 10 → Prop) : Prop :=
  ∀ k l, allowed k → allowed l → ∀ m, m≤(coreScreen k).size+(coreScreen l).size+16 →
  ∀ (a : Fin (coreScreen k).size → Fin m) (b : Fin (coreScreen l).size → Fin m),
  Function.Injective a → Function.Injective b → ∀ c d : Change, aligned k l c d a b →
  ∀ ed : Square → Fin m × Fin m, (∀ u, (ed u).1 ≠ (ed u).2) →
    let p := corePrice k
    let q := corePrice l
    let den := q.m.normalWeight*p.m.normalWeight
    let P := fun w s => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange c) a w s
    let Q := fun w s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange d) b w s
    Incompatible den P Q ∨ ∃ v : Pricing m, v.edges=ed ∧ v.Passes den P Q

private theorem compress_three {n k l : ℕ} (a : Fin k → Fin n) (b : Fin l → Fin n)
    (p : Square → Fin n × Fin n) :
    ∃ m≤k+l+16, ∃ (e : Fin m ↪ Fin n) (a' : Fin k → Fin m) (b' : Fin l → Fin m)
      (p' : Square → Fin m × Fin m),
      (∀ i, e (a' i)=a i) ∧ (∀ j, e (b' j)=b j) ∧
        ∀ u, e (p' u).1=(p u).1 ∧ e (p' u).2=(p u).2 := by
  let f : (Fin k ⊕ Fin l) ⊕ (Square ⊕ Square) → Fin n :=
    Sum.elim (Sum.elim a b) (Sum.elim (fun u => (p u).1) (fun u => (p u).2))
  obtain ⟨m,hm,e,r,hr⟩ := compress f
  exact ⟨m,by simpa [Square] using hm,e,fun i => r (.inl (.inl i)),fun j => r (.inl (.inr j)),
    fun u => (r (.inr (.inl u)), r (.inr (.inr u))),
    fun i => hr (.inl (.inl i)),fun j => hr (.inl (.inr j)),
    fun u => ⟨hr (.inr (.inl u)),hr (.inr (.inr u))⟩⟩

private theorem normalized_mean {n d : ℕ} (hd : 0<d) (x : ℝ) (f : Word n → ℤ)
    (h : (d:ℝ)*x ≤ Product.mean (Word n) (fun w => (f w:ℝ))) :
    x ≤ Product.mean (Word n) (fun w => (f w:ℝ)/d) := by
  rw [mean_expect,Fintype.expect_eq_sum_div_card,←Finset.sum_div,div_right_comm,
    ←Fintype.expect_eq_sum_div_card,←mean_expect,le_div_iff₀ (by exact_mod_cast hd : (0:ℝ)<d)]
  simpa only [mul_comm x] using h

theorem productPrices_of_distinct_pairs {allowed : Fin 10 → Prop} (checked : DistinctPairChecks allowed) :
    Classification.ProductPrices allowed := by
  intro n hn g T hT y z hy hz ygraph zgraph
  obtain ⟨k,hk,occ⟩ := ygraph
  obtain ⟨l,hl,occ'⟩ := zgraph
  obtain ⟨A⟩ := CorePrices.Chart.of_occurs occ
  obtain ⟨B⟩ := CorePrices.Chart.of_occurs occ'
  let S := extend T (y+z)
  let points := fun u => Product.outerPoint (AnchorPrice.threeEquiv u)
  let ends := fun u => (OrderedChart.head hn g S (points u), OrderedChart.tail hn g S (points u))
  have hsize : 2≤n := by
    have two := (by decide : ∀ j : Fin 10, 2≤(coreScreen j).size) k
    have h := Fintype.card_le_of_embedding A.hats
    simpa only [Fintype.card_fin] using two.trans (by simpa only [Fintype.card_fin] using h)
  have ne (u) : (ends u).1≠(ends u).2 := by
    simpa only [ends,OrderedChart.head,OrderedChart.tail,OrderedChart.ordered hsize] using
      Ordered.distinct hsize g (S (points u).val)
  obtain ⟨m,hm,e,a,b,ed,ha,hb,edges⟩ := compress_three A.hats B.hats ends
  have ai : Function.Injective a := fun x y h => A.hats.injective ((ha x).symm.trans ((congrArg e h).trans (ha y)))
  have bi : Function.Injective b := fun x y h => B.hats.injective ((hb x).symm.trans ((congrArg e h).trans (hb y)))
  have old : aligned k l A.change B.change a b := by
    intro u v same zero
    have ee := common_edges A B u v same zero
    dsimp only at ee ⊢
    exact ⟨e.injective ((hb _).trans (ee.1.trans (ha _).symm)),e.injective ((hb _).trans (ee.2.trans (ha _).symm))⟩
  have distinct u : (ed u).1≠(ed u).2 :=
    fun h => ne u ((edges u).1.symm.trans ((congrArg e h).trans (edges u).2))
  rcases checked k l hk hl m hm a b ai bi A.change B.change old ed distinct with low|⟨v,ev,hv⟩
  · rcases mixed_exclusion A B (corePrice k) (corePrice l) hT e a b ha hb low with h|h
    · exact (hy.not_ge h).elim
    · exact (hz.not_ge h).elim
  · have positive := Nat.mul_pos (corePrice l).positive (corePrice k).positive
    apply v.ordered_certificate e hn g T y z (by simpa only [ev] using edges) positive _ _ hy hz _ _ hv
    · apply normalized_mean positive
      simpa only [Int.cast_mul] using A.scaled_row (corePrice k) hT e a ha (corePrice l).m.normalWeight
    · apply normalized_mean positive
      simpa only [Int.cast_mul,Nat.mul_comm (corePrice l).m.normalWeight (corePrice k).m.normalWeight] using
        B.scaled_row (corePrice l) hT e b hb (corePrice k).m.normalWeight

end Levine.CorePrices
