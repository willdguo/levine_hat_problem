import Levine.AnchorPriceRival
import Levine.AnchorPriceBound
import Levine.OrderedChart
import Levine.GraphBounds
import Levine.Terminal.Signature

namespace Levine.AnchorPrice

open Anchor CutSpace QuotientBridge QuotientSymmetry GraphRelabel FiniteGame Terminal Finset
open scoped BigOperators Classical

def Verified.signature (V : Verified) : Signature := ⟨V.orientation,V.stars⟩

theorem Verified.placement (V : Verified) {n : ℕ} (i j : Point → Fin n) (hs : V.signature.Realizes i j) :
    ∃ e : Fin V.hats ↪ Fin n, ∀ v : Slot, i (numbered v)=e (V.model.edge v).1 ∧ j (numbered v)=e (V.model.edge v).2 := by
  obtain ⟨place,hinj,hends⟩ := hs
  have inRange (k : Fin V.hats) : k.val∈{k | k<V.signature.stars.length} := by
    change k.val<V.stars.length
    rw [V.size]
    exact k.isLt
  let e : Fin V.hats ↪ Fin n := ⟨fun k => place k.val,fun a b h => Fin.ext (hinj (inRange a) (inRange b) h)⟩
  refine ⟨e,fun t => ?_⟩
  specialize hends t
  change (GraphRecord.ends V.orientation V.stars (t.val+1)).map place=_ at hends
  rw [V.edges] at hends
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at hends
  exact ⟨hends.1.symm,hends.2.symm⟩

private theorem half_zero {n : ℕ} (hn : 0<n) (g : Strategy n) : halfRange hn g 0=0 := by
  have unit (j : Fin n) : signed ((physicalWord n 0) j)=1 := rfl
  have zero (i : Fin n) : score g (physicalWord n 0) i=0 := by simp only [score,unit,mul_one,sum_signed_coordinate]
  simp only [halfRange,maxScore,minScore,zero,sub_self,Int.cast_zero,zero_div]

private theorem sum_nonzero {R : Four → ℝ} (hz : R 0=0) : (∑ v : Point,R v.val)=∑ v : Four,R v := by
  have H := Fintype.sum_subtype_add_sum_subtype (fun v : Four => v≠0) R
  have empty : (∑ v : {w : Four // ¬w≠0},R v.val)=0 := Finset.sum_eq_zero fun v _ =>
    (congrArg R (not_not.mp v.property)).trans hz
  simpa only [empty,add_zero] using H

private theorem real_row {m n : ℕ} {a : ℕ} (M : Model m a) (e : Fin m ↪ Fin n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (he : ∀ v : Slot,i (numbered v)=e (M.edge v).1 ∧ j (numbered v)=e (M.edge v).2) (t : Slot) :
    rowMean i j f (numbered t) = 𝔼 x : Word n, (M.row t (fun k => x (e k)) (SevenPhysical.label (f x)):ℝ) := by
  have cut : ∀ s v : Slot, SevenHat.inside s v=member (numbered s).val (numbered v) := by decide
  have cost (x : Word n) (v : Slot) :
      arrow (M.edge v) (fun k => x (e k)) (Terminal.phase (SevenPhysical.label (f x)) v) =
        value i j f x (numbered v) := by simp only [arrow,Terminal.phase,SevenPhysical.label_sign,value,(he v).1,(he v).2]
  rw [Fintype.expect_eq_sum_div_card,rowMean]
  congr 1
  simp only [rowSum,Model.row,cut,cost,← Int.cast_sum]
  rw [← numbered.sum_comp (fun v => if member (numbered t).val v then ∑ x,value i j f x v else 0)]
  rw [Finset.sum_comm (f:=fun (x : Word n) (v : Slot) => _)]
  congr 1
  apply Finset.sum_congr rfl
  intro v _
  split <;> simp_all

private theorem real_chart {m n a : ℕ} (M : Model m a) (e : Fin m ↪ Fin n) (hn : 0<n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (c : GraphRelabel.Change)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (range : ∀ v : Point,halfRange hn g (S v.val)=(↑(∑ x,value i j f x v):ℝ)/wordCount n)
    (he : ∀ v : Slot,c.head i j (numbered v)=e (M.edge v).1 ∧ c.head j i (numbered v)=e (M.edge v).2) :
    (𝔼 x : Word n, (M.chart (fun k => x (e k)) (SevenPhysical.label (c.selector f x)):ℝ)) =
      ∑ v : Four, halfRange hn g (S v) := by
  let p := numbered.trans (points c.basis)
  have cost (x : Word n) (v : Slot) : arrow (M.edge v) (fun k => x (e k))
      (Terminal.phase (SevenPhysical.label (c.selector f x)) v) =
      value (c.head i j) (c.head j i) (c.selector f) x (numbered v) := by
    simp only [arrow,Terminal.phase,SevenPhysical.label_sign,value,(he v).1,(he v).2]
  simp only [Model.chart,Int.cast_sum,Finset.expect_sum_comm,cost]
  rw [← sum_nonzero (R:=fun v => halfRange hn g (S v)) (by simp [half_zero]),
    ← p.sum_comp (fun v : Point => halfRange hn g (S v.val))]
  apply Finset.sum_congr rfl
  intro v _
  rw [Fintype.expect_eq_sum_div_card,← Int.cast_sum,total_change,range]
  rfl

/-- A recorded nonlinear certificate excludes the original high
exterior under every allowed coordinate change, orientation shift,
and global reversal. The global score hypothesis supplies the credit
when a competitor leaves its third generator free. -/
theorem Verified.physical_excludes (V : Verified) {n : ℕ} (hn : 0<n) (g : Strategy n)
    (high : 2/5<bestValue hn g) (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (c : GraphRelabel.Change)
    (occurs : let i := OrderedChart.head hn g (extend T y)
              let j := OrderedChart.tail hn g (extend T y)
              V.signature.Realizes (c.head i j) (c.head j i)) : exterior (halfRange hn g) T y≤16/5 := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  let B := exterior (halfRange hn g) T y
  let r := chartRead c S g
  obtain ⟨e,he⟩ := V.placement (c.head i j) (c.head j i) occurs
  have range := OrderedChart.range_eq hn g S
  have rows := bounds_change c i j f (physical_bounds hn g hT y i j f range).1
  apply V.of_constraints e r B
  · intro t
    exact (rows (numbered t)).trans_eq (real_row V.model e _ _ _ he t)
  · intro k
    let A := V.model.rival k
    let vis (x : Word n) := fun j => x (e j)
    have hin := rival_interior A e hn g T hT y c high (V.unused k)
    have hchart := real_chart V.model e hn g S c i j f range he
    rw [split_chart] at hchart
    change (𝔼 x : Word n, (V.model.chart (vis x) (r x):ℝ))=interior (halfRange hn g) T+B at hchart
    change (𝔼 x : Word n, (A.amount (vis x) (r x):ℝ)) + _ ≤ interior (halfRange hn g) T at hin
    change B+(if A.free then (8/5:ℝ) else 0) ≤ 𝔼 x : Word n,
      ((V.model.chart (vis x) (r x)- A.amount (vis x) (r x):ℤ):ℝ)
    simp only [Int.cast_sub,Finset.expect_sub_distrib,hchart]
    linarith only [hin]

end Levine.AnchorPrice
