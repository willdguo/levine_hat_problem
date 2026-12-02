import Levine.CoreProduct
import Levine.CorePriceData
import Levine.Classification
import Levine.SevenProductOldEdges

/-! A uniform finite sufficient test for the two product branches.
Only the finitely many formal coordinate changes, placements of two
graphs, and placements of eight additional ordered edges enter the test. -/

namespace Levine.CorePrices

open Anchor CutSpace FiniteGame QuotientBridge GraphRelabel Terminal OldProfile
open SevenProduct (swapEnds Incompatible Gauge Square Pricing)
open scoped BigOperators Classical

set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

theorem common_edges {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {left c : Fin 10} (A : CorePrices.Chart hn g T y left) (B : CorePrices.Chart hn g T z c) (k l : Slot)
    (same : A.change.basis (numbered k).val=B.change.basis (numbered l).val)
    (zero : (A.change.basis (numbered k).val).2=0) :
    let (i,j) := swapEnds (A.change.swap (numbered k) != B.change.swap (numbered l)) ((coreScreen left).edge k)
    B.hats ((coreScreen c).edge l).1=A.hats i ∧ B.hats ((coreScreen c).edge l).2=A.hats j := by
  let p := QuotientSymmetry.points A.change.basis (numbered k)
  let q := QuotientSymmetry.points B.change.basis (numbered l)
  have eql : p=q := Subtype.ext same
  have val₂ : p.val.2=0 := zero
  have observation : (extend T y) p.val=(extend T z) q.val := by
    rw [← eql]
    simp [extend,val₂]
  have H := congrArg (fun a => (OrderedChart.atWord hn g a).1) observation
  have J := congrArg (fun a => (OrderedChart.atWord hn g a).2) observation
  change OrderedChart.head hn g (extend T y) p=OrderedChart.head hn g (extend T z) q at H
  change OrderedChart.tail hn g (extend T y) p=OrderedChart.tail hn g (extend T z) q at J
  have a := A.placed k
  have b := B.placed l
  change (let t := swapEnds _ ((coreScreen left).edge k);
    B.hats ((coreScreen c).edge l).1=A.hats t.1 ∧ B.hats ((coreScreen c).edge l).2=A.hats t.2)
  cases u : A.change.swap (numbered k) <;> cases v : B.change.swap (numbered l) <;>
    simp only [GraphRelabel.Change.head,u,v,Bool.false_eq_true,if_false,if_true] at a b <;>
    simp only [swapEnds,Bool.bne_false,Bool.bne_true,Bool.not_true,
      Bool.not_false,Bool.false_eq_true,if_false,if_true,Prod.fst_swap,Prod.snd_swap]
  · exact ⟨b.1.symm.trans (H.symm.trans a.1),b.2.symm.trans (J.symm.trans a.2)⟩
  · exact ⟨b.1.symm.trans (J.symm.trans a.2),b.2.symm.trans (H.symm.trans a.1)⟩
  · exact ⟨b.1.symm.trans (H.symm.trans a.2),b.2.symm.trans (J.symm.trans a.1)⟩
  · exact ⟨b.1.symm.trans (J.symm.trans a.1),b.2.symm.trans (H.symm.trans a.2)⟩


def aligned {m : ℕ} (k l : Fin 10) (c d : Change)
    (a : Fin (coreScreen k).size → Fin m) (b : Fin (coreScreen l).size → Fin m) : Prop :=
  ∀ u v : Slot, c.basis (numbered u).val=d.basis (numbered v).val → (c.basis (numbered u).val).2=0 →
    let e := swapEnds (c.swap (numbered u) != d.swap (numbered v)) ((coreScreen k).edge u)
    b ((coreScreen l).edge v).1=a e.1 ∧ b ((coreScreen l).edge v).2=a e.2

/-- On a specified joint placement, either the two high exteriors are
incompatible or a checked integer price bounds the eight product slots.
The two normal weights use the same denominator after cross-multiplication. -/
def PairChecks (allowed : Fin 10 → Prop) : Prop :=
  ∀ k l, allowed k → allowed l → ∀ m, m≤(coreScreen k).size+(coreScreen l).size+16 →
  ∀ (a : Fin (coreScreen k).size → Fin m) (b : Fin (coreScreen l).size → Fin m),
  Function.Injective a → Function.Injective b → ∀ c d : Change, aligned k l c d a b →
  ∀ ed : Square → Fin m × Fin m,
    let p := corePrice k
    let q := corePrice l
    let den := q.m.normalWeight*p.m.normalWeight
    let P := fun w s => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange c) a w s
    let Q := fun w s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange d) b w s
    Incompatible den P Q ∨ ∃ v : Pricing m,v.edges=ed ∧ v.Passes den P Q

theorem productPrices_of_checks {allowed : Fin 10 → Prop} (checked : PairChecks allowed) :
    Classification.ProductPrices allowed := by
  intro n hn g T hT y z hy hz ygraph zgraph
  obtain ⟨k,hk,occ⟩ := ygraph
  obtain ⟨l,hl,occ'⟩ := zgraph
  obtain ⟨A⟩ := Chart.of_occurs occ
  obtain ⟨B⟩ := Chart.of_occurs occ'
  obtain ⟨m,hm,e,a,b,ed,ha,hb,edges⟩ := product_placement A B
  have ai : Function.Injective a := fun x y h => A.hats.injective ((ha x).symm.trans ((congrArg e h).trans (ha y)))
  have bi : Function.Injective b := fun x y h => B.hats.injective ((hb x).symm.trans ((congrArg e h).trans (hb y)))
  have old : aligned k l A.change B.change a b := by
    intro u v same zero
    have ee := common_edges A B u v same zero
    dsimp only at ee ⊢
    exact ⟨e.injective ((hb _).trans (ee.1.trans (ha _).symm)),e.injective ((hb _).trans (ee.2.trans (ha _).symm))⟩
  rcases checked k l hk hl m hm a b ai bi A.change B.change old ed with low|⟨v,eq,hv⟩
  · rcases mixed_exclusion A B (corePrice k) (corePrice l) hT e a b ha hb low with left|right
    · exact (hy.not_ge left).elim
    · exact (hz.not_ge right).elim
  · refine ⟨product_certificate A B (corePrice k) (corePrice l) hT e a b ha hb v ?_ hv⟩
    intro u
    rw [eq]
    exact edges u

theorem at_most_thirty_eight (k l : Fin 10) : (coreScreen k).size+(coreScreen l).size+16≤38 := by
  have small : ∀ j : Fin 10,(coreScreen j).size≤11 := by decide
  have := small k
  have := small l
  omega

end Levine.CorePrices
