import Levine.PhysicalPlaneNormalType
import Levine.RankSevenPlane
import Levine.FourCutLifts
import Levine.QuotientCoding

/-! A nonzero formal normal selects seven positions. Some quotient
spaces require the restriction of every vertex star to these positions
to be a linear character. Each such star meets the seven positions
in zero or four places. The physical endpoints contribute fourteen
incidences, so no graph can realize such a quotient. -/

namespace Levine.PhysicalPlaneRows

open Anchor CutSpace QuotientBridge SpaceCensus GraphReduction RankSeven Finset
open scoped BigOperators

def plane (a : Normal) : Finset Point := univ.filter (fun v => !(member (pointOfNat a.val) v))
def mask (a : Normal) := 32767 ^^^ Quotient.simplexMask a.val

private theorem plane_test : ∀ a : Normal, a≠0 →
    (plane a).card=7 ∧ ∀ t : Four,(4:ℤ) ∣ weightOn (plane a) (FourSubspaces.simplex t) := by decide +kernel

private theorem membership : ∀ (a : Normal) (j : Fin 15),
    numbered j∈plane a → (mask a).testBit j.val=true := by decide +kernel

def agrees (a : Normal) (w : SpaceCensus.Code) (s : Fin 16) :=
  (mask a &&& (Quotient.sectionMask w.val ^^^ Quotient.simplexMask s.val))==0

def fits (a : Normal) (b : Basis) := b.all (fun w => (List.finRange 16).any (agrees a w))

private theorem agree_at (a : Normal) (w : SpaceCensus.Code) (s : Normal) (ok : agrees a w s=true)
    (v : Point) (inside : v∈plane a) : zeroSection (vector w) v=FourSubspaces.simplex (pointOfNat s.val) v := by
  let j := numbered.symm v
  have at_j : numbered j=v := numbered.apply_symm_apply _
  have active := membership a j (at_j.symm ▸ inside)
  have zero := beq_iff_eq.mp ok
  have e := congrArg (fun x : ℕ => x.testBit j.val) zero
  change (mask a &&& (Quotient.sectionMask w.val ^^^ Quotient.simplexMask s.val)).testBit j.val=Nat.testBit 0 j.val at e
  rw [Nat.zero_testBit,Nat.testBit_and,Nat.testBit_xor,active,Bool.true_and] at e
  have equal : (Quotient.sectionMask w.val).testBit j.val=(Quotient.simplexMask s.val).testBit j.val :=
    (by decide : ∀ x y : Bool,(x ^^ y)=false → x=y) _ _ e
  have left := section_bit (vector w) j
  have enc : Quotient.encode (vector w)=w.val := congrArg Fin.val (encoded_vector w)
  rw [enc,at_j] at left
  rw [left,simplex_bit,at_j] at equal
  exact (by decide : ∀ x y : Bit,decide (x≠0)=decide (y≠0) → x=y) _ _ equal

private def restrict (a : Normal) : (Point→Bit) →ₗ[Bit] (↥(plane a)→Bit) where
  toFun c v := c v.val
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem excludes (a : Normal) (a0 : a≠0) (b : Basis) (tested : fits a b=true)
    {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v) :
    ¬ LinearMap.range (projected i j) ≤ decode b := by
  intro inside
  let R := restrict a
  let L := LinearMap.range (R.comp FourSubspaces.simplex)
  let A := R.comp QuotientSymmetry.sectionLinear
  have spans : decode b ≤ L.comap A := by
    apply RankSeven.decode_le
    intro w hw
    obtain ⟨s,_,yes⟩ := List.any_eq_true.mp (List.all_eq_true.mp tested w hw)
    exact ⟨pointOfNat s.val,funext (fun v => (agree_at a w s yes v.val v.property).symm)⟩
  obtain ⟨seven,divisible⟩ := plane_test a a0
  apply divisible_cut_obstruction i j distinct (plane a) 4 (by rw [seven]; decide)
  rintro c ⟨x,rfl⟩
  let c := cutMap i j x
  have belongs : R (zeroSection (coordinates c))∈L := spans (inside (LinearMap.mem_range_self _ x))
  have linearTerm : R (FourSubspaces.simplex (axisValues c))∈L := ⟨_,rfl⟩
  have split : c=zeroSection (coordinates c)-FourSubspaces.simplex (axisValues c) := by
    funext v
    change c v=zeroSection (coordinates c) v-dot (axisValues c) v.val
    rw [zeroSection_coordinates]; abel
  have actual : R c∈L := by
    rw [split,map_sub]; exact L.sub_mem belongs linearTerm
  obtain ⟨t,et⟩ := actual
  have score : weightOn (plane a) c=weightOn (plane a) (FourSubspaces.simplex t) := by
    apply sum_congr rfl
    intro v hv
    have eq : (FourSubspaces.simplex t) v=c v := congrFun et ⟨v,hv⟩
    simp only [bits,eq]
  exact score.symm ▸ divisible t

end Levine.PhysicalPlaneRows
