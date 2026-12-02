import Levine.RankEightPacking
import Levine.TetrahedronScreen

/-! The enumerated scores dominate the actual unsigned cut maximum
and the actual marked-split penalized maximum in their respective
physical cases. -/

namespace Levine.RankEight.Packing

open Anchor CutSpace Quotient QuotientBridge RankEightIdentification GradientMask Finset
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators Classical

private theorem asBits (m : ℕ) : bits (signBits m)=cutBits m := by
  funext p; cases h:cutBits m p <;> simp [bits,signBits,h]

private theorem intersections (m : ℕ) (r : Fin 16) :
    hits (cutBits m) (pointOfNat r.val)=(pop15 (m &&& simplexMask r.val) : ℤ) := by
  unfold hits pop15
  rw [←Equiv.sum_comp numbered (fun v=>indicator (cutBits m v && member (pointOfNat r.val) v)),pop_eq_sum]
  simp only [cutBits,numbered.symm_apply_apply,Nat.testBit_and,simplex_bit]

private def term (s : Shape) (w j : ℕ) :=
  pop15 (RankEight.physicalWord s w &&& simplexMask (j+1)) -
    if s=.tetrahedron ∧ coreCut s w=RankEight.splitMask ∧ simplexMask (j+1) &&& coreMask=RankEight.splitMask then 2 else 0

private theorem fold_start (a : ℕ) (xs : List ℕ) (f : ℕ→ℕ) :
    a ≤ xs.foldl (fun best j=>max best (f j)) a := by
  induction xs generalizing a with
  | nil => rfl
  | cons h t ih => exact (le_max_left _ _).trans (ih _)

private theorem fold_entry {j : ℕ} (a : ℕ) (xs : List ℕ) (f : ℕ→ℕ) (hj : j∈xs) :
    f j≤xs.foldl (fun best k=>max best (f k)) a := by
  induction xs generalizing a with
  | nil => simp at hj
  | cons h t ih =>
    rcases List.mem_cons.mp hj with rfl|mem
    · exact (le_max_right _ _).trans (fold_start _ _ _)
    · exact ih _ mem

private theorem entry_le (s : Shape) (w : ℕ) (j : Fin 15) : (term s w j.val : ℤ)≤score s w :=
  Int.ofNat_le.mpr (fold_entry 0 (List.range 15) (term s w) (List.mem_range.mpr j.isLt))

private theorem corePresent : ∀ k : Fin 6, coreMask.testBit (numbered.symm (slot k)).val=true := by decide
private theorem splitBits : ∀ k : Fin 6, RankEight.splitMask.testBit (numbered.symm (slot k)).val=Levine.Tetrahedron.splitMask 1 k := by decide

private theorem matched (x : Cube (dim .tetrahedron)) (r : Fin 16)
    (c : coreCut .tetrahedron (encode x)=RankEight.splitMask) (h : simplexMask r.val &&& coreMask=RankEight.splitMask) :
    ∀ k, bits (write .tetrahedron x) (slot k)=Levine.Tetrahedron.splitMask 1 k ∧
      member (pointOfNat r.val) (slot k)=Levine.Tetrahedron.splitMask 1 k := by
  intro k
  constructor
  · change decide (write _ _ _ ≠ 0)=_
    rw [write_core]
    change bits (signBits (coreCut _ (encode (low x)))) (slot k)=_
    rw [asBits]
    change (coreCut _ (encode (low x))).testBit _=_
    rw [←cut_low,c,splitBits]
  · have H := congrArg (fun m:ℕ=>m.testBit (numbered.symm (slot k)).val) h
    simpa only [Nat.testBit_and,corePresent,Bool.and_true,simplex_bit,numbered.apply_symm_apply,splitBits] using H

private theorem zero_mem : ∀ p : Point,member (pointOfNat 0) p=false := by decide
private theorem hits_zero (c : Point→Bool) : hits c (pointOfNat 0)=0 := by
  simp only [hits,zero_mem,Bool.and_false,show indicator false=0 by decide,sum_const_zero]

private theorem all_code : ∀ t : Four,∃ r : Fin 16,pointOfNat r.val=t := by decide

private theorem pos_index {r : Fin 16} (h : r.val≠0) : ∃ j : Fin 15, j.val+1=r.val :=
  ⟨⟨r.val-1,by omega⟩,by change r.val-1+1=r.val; omega⟩

theorem unsigned_bound (x : Cube (dim .doubled)) : maxHits (bits (write .doubled x)) ≤ score .doubled (encode x) := by
  apply sup'_le
  intro t _
  obtain ⟨r,rfl⟩ := all_code t
  by_cases h:r.val=0
  · rw [h,hits_zero]
    exact Int.natCast_nonneg _
  · obtain ⟨j,hj⟩ := pos_index h
    have eq := intersections (RankEight.physicalWord .doubled (encode x)) r
    rw [←asBits,numeric] at eq
    rw [eq]
    simpa only [term,hj,reduceCtorEq,false_and,if_false,Nat.sub_zero] using entry_le .doubled (encode x) j

theorem penalized_bound (x : Cube (dim .tetrahedron)) :
    Levine.Tetrahedron.penalizedMax slot 1 (bits (write .tetrahedron x)) ≤ score .tetrahedron (encode x) := by
  apply sup'_le
  intro t _
  obtain ⟨r,rfl⟩ := all_code t
  unfold Levine.Tetrahedron.penalized
  by_cases h:r.val=0
  · rw [h,hits_zero]
    have nonneg : 0≤score .tetrahedron (encode x) := Int.natCast_nonneg _
    split <;> omega
  · obtain ⟨j,hj⟩ := pos_index h
    have eq := intersections (RankEight.physicalWord .tetrahedron (encode x)) r
    rw [←asBits,numeric] at eq
    rw [eq]
    have cap := entry_le .tetrahedron (encode x) j
    simp only [term,hj,true_and] at cap
    by_cases p : coreCut .tetrahedron (encode x)=RankEight.splitMask ∧ simplexMask r.val &&& coreMask=RankEight.splitMask
    · rw [if_pos p] at cap
      rw [if_pos (matched x r p.1 p.2)]
      omega
    · rw [if_neg p,Nat.sub_zero] at cap
      split <;> omega

end Levine.RankEight.Packing
