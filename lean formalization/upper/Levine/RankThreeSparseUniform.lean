import Levine.LowSignedUniformArithmetic
import Levine.RankThreeSparseData

/-! Every local word has an orientation-independent bound. The stored
mask singles out the words at which a sharper orientation table is
needed. Adding the constant bounds before comparing the remaining
tables avoids a sum of large bit planes at every local word. -/
namespace Levine.RankThreeSparse

open LowSigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open private balanced balanced_value from Levine.LowSignedUniformArithmetic

def capTest (bank : ℕ → Profile) (c : ℕ) :=
  if cap c < 15 then
    (bank c).cut == c && ((below (bank c).table (cap c + 1) &&& nativeMask) == nativeMask)
  else true

private def allWords (L : Layout) := List.finRange (2^L.count)

private def use (mask : ℕ) {n : ℕ} (x : Fin n) := mask.testBit x.val

private def constant (L : Layout) (tags : Array ℕ) (mask : ℕ) :=
  (((allWords L).filter (fun x => !(use mask x))).map (fun x => cap tags[x.val]!)).sum

private def subtotal (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask : ℕ) :=
  balanced L.count (((allWords L).filter (use mask)).map (L.rowTable bank tags))

def check (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ) :=
  (((allWords L).all (fun x => decide (cap tags[x.val]! < 15) &&
      decide (tags[x.val]! < 32768))) && decide (constant L tags mask ≤ 6*2^L.count)) &&
    (((below (subtotal L bank tags mask) (6*2^L.count-constant L tags mask+1) ||| exception) &&&
      nativeMask) == nativeMask)

private theorem sum_bound {α : Type} (xs : List α) (p : α → Bool) (f g : α → ℕ)
    (bound : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ ((xs.filter p).map f).sum + ((xs.filter (fun x => !(p x))).map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have tail := ih (fun a ha => bound a (List.mem_cons_of_mem _ ha))
    have head := bound x (List.mem_cons_self)
    cases h : p x <;> simp [h] <;> omega

set_option maxRecDepth 65536 in
set_option maxHeartbeats 12000000 in
set_option exponentiation.threshold 4096 in
theorem sound (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ)
    (tagged : ∀ x : Fin (2^L.count), tags[x.val]! < 32768 → tags[x.val]! = L.cutAt x.val)
    (verified : check L bank tags mask exception = true)
    (caps : ∀ c < 32768, capTest bank c = true) : L.uniformOK bank tags exception = true := by
  obtain ⟨⟨reads, room⟩, passed⟩ := by
    simpa only [check, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] using verified
  have one (x : Fin (2^L.count)) :=
    Bool.and_eq_true_iff.mp (List.all_eq_true.mp reads x (List.mem_finRange x))
  have certificate (x : Fin (2^L.count)) :
      (bank tags[x.val]!).cut = L.cutAt x.val ∧
      (below (bank tags[x.val]!).table (cap tags[x.val]! + 1) &&& nativeMask) = nativeMask := by
    have small := of_decide_eq_true (one x).2
    have h := caps tags[x.val]! small
    rw [capTest, if_pos (of_decide_eq_true (one x).1), Bool.and_eq_true, beq_iff_eq, beq_iff_eq] at h
    exact ⟨h.1.trans (tagged x small), h.2⟩
  apply Bool.and_eq_true_iff.mpr
  refine ⟨List.all_eq_true.mpr (fun x _ => beq_iff_eq.mpr (certificate x).1), beq_iff_eq.mpr ?_⟩
  apply Nat.eq_of_testBit_eq
  intro k
  rw [Nat.testBit_and, Nat.testBit_or]
  by_cases hk : k < 1024
  · let z : Fin 1024 := ⟨k,hk⟩
    have nz : nativeMask.testBit k = true := (Nat.testBit_two_pow_sub_one 1024 k).trans (decide_eq_true hk)
    rw [nz, Bool.and_true]
    cases miss : exception.testBit k with
    | true => simp
    | false =>
      rw [Bool.or_false]
      apply (below_spec _ _ (code z)).mpr
      have good := congrArg (fun n : ℕ => n.testBit k) passed
      simp only [Nat.testBit_and, Nat.testBit_or, miss, nz, Bool.or_false, Bool.and_true] at good
      have localCap := (below_spec _ _ (code z)).mp good
      let f (x : Fin (2^L.count)) := value (L.rowTable bank tags x) (code z)
      let g (x : Fin (2^L.count)) := cap tags[x.val]!
      have bound (x : Fin (2^L.count)) : f x ≤ g x := by
        let s := GradientSyndrome.key (L.negAt x.val)
        let a := xorIndex z s
        have h := congrArg (fun n : ℕ => n.testBit a.val) (certificate x).2
        have inside : nativeMask.testBit a.val = true :=
          (Nat.testBit_two_pow_sub_one 1024 a.val).trans (decide_eq_true a.isLt)
        simp only [Nat.testBit_and, inside, Bool.and_true] at h
        have capWord := (below_spec _ _ (code a)).mp h
        change value (((bank tags[x.val]!).table).map (shift (code s))) (code z) ≤ cap tags[x.val]!
        rw [value_shift]
        exact Nat.le_of_lt_succ capWord
      have total : value (L.totalTable bank tags) (code z) = ((allWords L).map f).sum := by
        simp only [Layout.totalTable, balanced_value, allWords, List.finRange, List.map_ofFn, Function.comp_def, f]
      have part : value (subtotal L bank tags mask) (code z) =
          (((allWords L).filter (use mask)).map f).sum := by
        simp only [subtotal, balanced_value, List.map_map, Function.comp_def, f]
      have compare := sum_bound (allWords L) (use mask) f g (fun x _ => bound x)
      change ((allWords L).map f).sum ≤ (((allWords L).filter (use mask)).map f).sum +
        constant L tags mask at compare
      rw [total]
      rw [part] at localCap
      omega
  · have h : nativeMask.testBit k = false :=
      (Nat.testBit_two_pow_sub_one 1024 k).trans (decide_eq_false hk)
    simp [h]

end Levine.RankThreeSparse
