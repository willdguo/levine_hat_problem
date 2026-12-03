import Levine.RankSevenTetrahedralPrice
import Levine.RankSevenChartPrice
import Levine.RankEightScoreLaw

/-! Signed information from any marked subset of the fifteen edges. On an
active edge where the two formal labels differ, the signed contribution is
one or minus one. Knowing one endpoint color on a marked edge determines
which of these two values occurs. -/

namespace Levine.RankSeven.CoreScore

open Anchor CutSpace FiniteGame Quotient QuotientBridge GradientMask WeightedCuts SpaceCensus Finset
open scoped BigOperators Classical
open private pop_eq_sum from Levine.QuotientCoding
open private weighted paired from Levine.WeightedCuts
open private all_weights from Levine.TetrahedronScreen
open private observation_mean from Levine.RankSevenTetrahedralPrice

/-- The deficit contributed by marked crossings on which the first color
and the second formal label differ. The two formal labels differ on each
crossing counted in `support`. -/
def signedTerm (cut marked first : ℕ) (t b : Fin 16) : ℤ :=
  let support := cut &&& simplexMask t.val
  (pop15 support : ℤ) - 2*pop15 (support &&& marked &&& (first ^^^ simplexMask b.val))

private theorem pop_sum (m : ℕ) : (pop15 m : ℤ)=∑ v : Point,indicator (cutBits m v) := by
  rw [←Equiv.sum_comp numbered (fun v=>indicator (cutBits m v))]
  unfold pop15
  rw [pop_eq_sum]
  simp only [cutBits,numbered.symm_apply_apply]

private theorem align (r : Four) (v : Point) :
    cutBits (simplexMask (Ambient.fourCode r).val) v=member r v := by
  change (simplexMask _).testBit (numbered.symm v).val=_
  rw [simplex_bit,Ambient.point_code,numbered.apply_symm_apply]

theorem signed_bound {n : ℕ} (d : Levine.Catalogue.Diagram n) (x : Word n) (a b : Four)
    (cut marked first : ℕ) (hc : cutBits cut=active d.first d.second x)
    (hf : ∀ v : Point,cutBits marked v=true → cutBits first v=x (d.first v)) :
    hitsAt (fun _=>1) d.first d.second x a-hitsAt (fun _=>1) d.first d.second x b ≤
      8*signedTerm cut marked first (Ambient.fourCode (a+b)) (Ambient.fourCode b) := by
  let Z (v : Point) := positiveHit (x (d.first v)) (x (d.second v)) (member a v)-
      positiveHit (x (d.first v)) (x (d.second v)) (member b v)
  have base : ∀ p q u v m s : Bool,(m=true → s=p) →
      positiveHit p q u-positiveHit p q v ≤
        indicator ((p != q) && (u != v)) - 2*indicator (((p != q) && (u != v)) && m && (s ^^ v)) := by decide
  have atom (v : Point) : Z v ≤
      indicator (cutBits (cut &&& simplexMask (Ambient.fourCode (a+b)).val) v) -
      2*indicator (cutBits ((cut &&& simplexMask (Ambient.fourCode (a+b)).val) &&& marked &&&
        (first ^^^ simplexMask (Ambient.fourCode b).val)) v) := by
    have andBits (m k : ℕ) : cutBits (m &&& k) v=(cutBits m v && cutBits k v) := Nat.testBit_and ..
    have xorBits (m k : ℕ) : cutBits (m ^^^ k) v=(cutBits m v ^^ cutBits k v) := Nat.testBit_xor ..
    have changeLabel : member (a+b) v=(member a v != member b v) := by
      rw [member,QuotientBridge.dot_add]
      exact (by decide : ∀ s t : Bit,decide (s+t≠0)=(decide (s≠0) != decide (t≠0))) _ _
    simp only [andBits,xorBits,align,changeLabel,hc]
    exact base _ _ _ _ _ _ (hf v)
  have pay := sum_le_sum (s:=univ) fun v _=>atom v
  simp only [sum_sub_distrib,←Finset.mul_sum,←pop_sum] at pay
  have weights (v : Point) : edgeWeight (fun _=>1) v=8 := all_weights v
  simp only [hitsAt,weights,←Finset.mul_sum,←mul_sub,←sum_sub_distrib]
  exact mul_le_mul_of_nonneg_left pay (by decide)

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (cost : (Point→Bit)→ℤ)
    (bound : ∀ x : Word n,∀ a b : Four,hitsAt (fun _=>1) d.first d.second x a-
      hitsAt (fun _=>1) d.first d.second x b≤8*cost (cutMap d.first d.second ((physicalWord n).symm x)))
    (small : let T:=Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap d.first d.second))
      (∑ x:T,cost (Ambient.packed 7 k.val x.val))≤6*(Fintype.card T:ℤ)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  apply price_of_total
  intro f
  let F (x : Word n) := cost (cutMap d.first d.second ((physicalWord n).symm x))
  have pointBound (x : Word n) :
      8*((∑ v,value d.first d.second f x v)+(∑ v,value d.first d.second f (flip x) v))≤16*F x := by
    obtain ⟨a,b,e⟩ := paired (fun _=>1) d.first d.second f x
    simp only [weighted,show ∀ v : Point,edgeWeight (fun _=>1) v=8 from all_weights,←Finset.mul_sum] at e
    have h := bound x a b
    dsimp only [F]
    linarith only [e,h]
  have combined := sum_le_sum (s:=univ) fun x _=>pointBound x
  rw [←Finset.mul_sum,sum_add_distrib,sum_flip (fun x=>∑ v,value d.first d.second f x v),←Finset.mul_sum] at combined
  have mean := observation_mean d.first d.second k image cost small
  change (∑ x,F x)≤_ at mean
  linarith only [mean,combined]

end Levine.RankSeven.CoreScore
