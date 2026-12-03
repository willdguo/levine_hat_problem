import Levine.RankSevenData.CoreLayouts
import Levine.RankSevenTotalPrice
import Levine.LowSigned

/-! Once all fifteen unordered pairs have been read, the exterior weights
can be taken uniform whenever the average signed range is at most six.
This statement permits any mask of orientations and any number of additional
ambient hats. -/

namespace Levine.RankSeven.FullLayout

open Anchor CutSpace FiniteGame QuotientBridge LowSigned GradientDistance GradientMask GradientScreen
open WeightedCuts Terminal Finset
open SevenProduct (uniformWords inputCount card_words)
open scoped BigOperators Classical
open private weighted paired from Levine.WeightedCuts
open private hits_physical from Levine.GradientScreen
open private all_weights from Levine.TetrahedronScreen

def Low (L : Layout) (mask : ℕ) :=
  (∑ r : Fin (2^L.count),distanceRange (L.cutAt r.val) (mask ^^^ L.negAt r.val))≤6*((2^L.count:ℕ):ℤ)

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (L : Layout) (e : Fin L.count ↪ Fin n)
    (o : Fin 15→Bool) (matchEdges : Cores.Matches L numbered d.first d.second e o)
    (mask : ℕ) (reads : ∀ u : Fin 15,mask.testBit u.val=o u) (paid : Low L mask) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  let cap (y : Word L.count) := distanceRange (L.crossing y) (mask ^^^ L.negative y)
  let total (x : Word n) := cap (x ∘ e)
  have physical (x : Word n) : GradientScreen.physical d.first d.second x=
    signedCut (cutBits (L.crossing (x ∘ e))) (signBits (mask ^^^ L.negative (x ∘ e))) := by
    funext v
    obtain ⟨u,rfl⟩:=numbered.surjective v
    have h:=matchEdges u
    simp only [signedCut,cutBits,signBits,numbered.symm_apply_apply,Layout.crossing,Layout.negative,
      Nat.testBit_xor,bits_read,reads,Function.comp_apply,GradientScreen.physical]
    cases hflag:o u <;> simp only [hflag,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at h <;>
      rw [h.1,h.2] <;> cases x (e (L.hat L.first u)) <;> cases x (e (L.hat L.second u)) <;> decide
  have word (x : Word n) (a b : Four) :
      hitsAt (fun _=>1) d.first d.second x a-hitsAt (fun _=>1) d.first d.second x b≤8*total x := by
    rw [hits_physical,hits_physical]
    have h := sub_le_sub (Finset.le_sup' (fun r=>hits (fun _=>1) (GradientScreen.physical d.first d.second x) r) (mem_univ a))
      (Finset.inf'_le (fun r=>hits (fun _=>1) (GradientScreen.physical d.first d.second x) r) (mem_univ b))
    apply h.trans
    change spread _ _≤_
    rw [physical,GradientMask.uniform_spread]
  apply price_of_total
  intro f
  have pairBound (x : Word n) :
      8*((∑ v,value d.first d.second f x v)+(∑ v,value d.first d.second f (flip x) v))≤16*total x := by
    obtain ⟨a,b,eq⟩:=paired (fun _=>1) d.first d.second f x
    simp only [weighted,show ∀ v : Point,edgeWeight (fun _=>1) v=8 from all_weights,←Finset.mul_sum] at eq
    linarith only [eq,word x a b]
  have combined:=sum_le_sum (s:=univ) fun x _=>pairBound x
  rw [←Finset.mul_sum,sum_add_distrib,FiniteGame.sum_flip (fun x=>∑ v,value d.first d.second f x v),←Finset.mul_sum] at combined
  have transport:=BookPair.sum_visible e false cap
  change (∑ x,total x)*(inputCount L.count:ℤ)=(∑ y,cap y)*(inputCount n:ℤ) at transport
  have reindex:=(uniformWords L.count).sum_comp cap
  change (∑ r : Fin (2^L.count),distanceRange (L.cutAt r.val) (mask ^^^ L.negAt r.val))=∑ y,cap y at reindex
  change _≤6*(inputCount L.count:ℤ) at paid
  rw [reindex] at paid
  have hi:=mul_le_mul_of_nonneg_right paid (Int.natCast_nonneg (inputCount n))
  rw [←transport] at hi
  have size : 0<(inputCount L.count:ℤ) := by unfold inputCount;positivity
  have mean : (∑ x,total x)≤6*(inputCount n:ℤ) := by
    apply le_of_mul_le_mul_right _ size
    rw [show (6:ℤ)*(inputCount n)*(inputCount L.count)=6*(inputCount L.count:ℤ)*(inputCount n) by ring]
    exact hi
  change _≤6*(Fintype.card (Word n):ℤ)
  rw [card_words]
  linarith only [mean,combined]

end Levine.RankSeven.FullLayout
