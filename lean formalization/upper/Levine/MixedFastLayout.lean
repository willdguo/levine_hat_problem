import Levine.MixedCoordinates

/-! Sort the fresh hats by filtering the list of indices in their
given order. This calculates the same numbering as the order
isomorphism used in the physical placement proof. -/

namespace Levine.Mixed

open OldProfile
open SevenProduct (Frame Square)

private def freshList {m : ℕ} (r : Overlap m) :=
  (List.finRange m).filter (fun i => (r i).isNone)

private theorem sorted_outside {m : ℕ} (r : Overlap m) :
    (outside r).sort (·≤·)=freshList r := by
  apply List.eq_of_perm_of_sorted (r:=fun a b : Fin m => a≤b)
  · apply List.perm_of_nodup_nodup_toFinset_eq ((outside r).sort_nodup _)
      ((List.nodup_finRange m).filter _)
    ext i
    cases h : r i <;> simp [freshList,outside,h]
  · exact (outside r).sort_sorted _
  · exact (List.pairwise_le_finRange m).sublist (List.filter_sublist ..)

private def hatNum {m : ℕ} (r : Overlap m) (i : Fin m) : ℕ :=
  match r i with
  | some a => a.val
  | none => 7+(freshList r).idxOf i

private theorem hat_num {m : ℕ} (r : Overlap m) (i : Fin m) :
    hatNum r i=(secondHat r i).val := by
  cases h : r i with
  | some a => simp [hatNum,secondHat,h,firstHat]
  | none =>
    simp only [hatNum,h,secondHat,dif_pos,Fin.natAdd,Finset.orderIsoOfFin_symm_apply,
      sorted_outside]

def fastNormalized (c : Fin 10) (f g : Frame) (s : Square) (rev : Bool) (r : Overlap (coreScreen c).size) :
    Layout :=
  ⟨c,(freshList r).length,pack 32 _ (hatNum r),
    pack 16 16 (fun i => (read f 0 i).val),pack 16 16 (fun i => (read g (shiftCode s) i).val),rev⟩

theorem fast_normalized (c : Fin 10) (f g : Frame) (s : Square) (rev : Bool) (r : Overlap (coreScreen c).size) :
    fastNormalized c f g s rev r=normalized c f g s rev r := by
  have size : (freshList r).length=(outside r).card := by
    rw [←sorted_outside,Finset.length_sort]
  have hats : hatNum r=fun i => (secondHat r i).val := funext (hat_num r)
  simp only [fastNormalized,normalized,size,hats]

end Levine.Mixed
