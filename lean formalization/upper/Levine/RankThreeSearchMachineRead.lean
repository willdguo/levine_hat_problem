import Levine.RankThreeSearchMachine
import Levine.RankThreeLayoutFlat

/-! The stand-alone search machine stores the mask portion of each exterior
price record. Its traversal agrees with the geometrically verified search. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace FiniteGame SpaceCensus
open private countBytes byte from Levine.RankThreeLayoutFast
open private widen from Levine.PhysicalLayoutSpan
open private all_agree from Levine.RankThreeLayoutFast

abbrev Machine := RankThreeSearchMachine.Model

def IndexTable.machine (c : IndexTable) : RankThreeSearchMachine.IndexTable := ⟨c.count, c.buckets, c.entries⟩

def ChartData.machine (c : ChartData) : Machine :=
  ⟨c.buckets, c.full, c.lower, c.unsigned.machine, c.signed.machine,
    c.groups.map (fun g => (g.count,g.masks))⟩

private theorem index_find (c : IndexTable) (x : ℕ) : c.machine.find x = c.find x := rfl

private theorem shift_read (v : Fin 128) (m n : ℕ) :
    RankThreeSearchMachine.shift v.val m n = Packed.shiftAux (widen (by decide) v) m n := by
  induction n with
  | zero => rfl
  | succ j ih =>
    by_cases h : j < 11
    · cases b : v.val.testBit j <;>
        simp only [RankThreeSearchMachine.shift, Packed.shiftAux, h, dite_true, if_true, widen, b,
          Bool.false_eq_true, if_false, ih] <;> rfl
    · simp only [RankThreeSearchMachine.shift, Packed.shiftAux, h, dite_false, if_false, ih]

private theorem extend_read (v : Fin 128) (m : ℕ) :
    RankThreeSearchMachine.extend v m = extend v m :=
  congrArg (m ||| ·) (shift_read v m 11)

private theorem bytes_read (n m : ℕ) : RankThreeSearchMachine.countBytes n m = countBytes n m := by
  induction n generalizing m with
  | zero => rfl
  | succ n ih => simp only [RankThreeSearchMachine.countBytes, countBytes, ih] <;> rfl

private theorem layout_read (s : List ℕ) : RankThreeSearchMachine.layoutCode s = layoutCode s := by
  induction s with
  | nil => rfl
  | cons a s ih => simp only [RankThreeSearchMachine.layoutCode, layoutCode, ih]

private theorem price_read (c : ChartData) (m : ℕ) : c.machine.paid m = c.paid m := by
  simp only [RankThreeSearchMachine.Model.paid, ChartData.paid, priceLookup, ChartData.machine,
    index_find, Array.size_map, ChartData.group, Array.getElem?_map]
  split <;> rfl

private theorem signed_read (c : ChartData) (rows : ℕ) (raw : ℕ → List ℕ) (s : List ℕ) :
    c.machine.signedRow rows raw s = signedLookup c.signed rows raw s := by
  simp only [RankThreeSearchMachine.Model.signedRow, signedLookup, ChartData.machine, layout_read, index_find]

private theorem leaf_read (c : ChartData) (rows : ℕ) (raw : ℕ → List ℕ) (m : ℕ) (s : List ℕ) :
    c.machine.leaf rows raw m s = fastLeaf c.full c.lower c.paid (signedLookup c.signed rows raw) m s := by
  simp only [RankThreeSearchMachine.Model.leaf, fastLeaf, bytes_read, price_read, signed_read]
  rfl

private theorem visit_read (c : ChartData) (table rows : ℕ) (raw : ℕ → List ℕ)
    (n once closed last lower : ℕ) (s : List ℕ) (m : ℕ) :
    RankThreeSearchMachine.visit table c.machine.slot (c.machine.leaf rows raw) n once closed last lower s m =
    flatDescend table c.slot (fastLeaf c.full c.lower c.paid (signedLookup c.signed rows raw)) n once closed last lower s m := by
  induction n generalizing once closed last lower s m with
  | zero => simp only [RankThreeSearchMachine.visit, flatDescend, leaf_read] <;> rfl
  | succ n ih =>
    simp only [RankThreeSearchMachine.visit, flatDescend, RankThreeSearchMachine.halt, LayoutClosure.halt,
      RankThreeSearchMachine.pivot, LowStarSearch.pivot, leaf_read]
    split
    · rfl
    · split
      · rfl
      · congr 1
        apply all_agree
        intro a ha
        split
        · rw [extend_read, ih]
        · rfl

theorem ChartData.machine_read (c : ChartData) (table rows : ℕ) (raw : ℕ → List ℕ) :
    c.machine.search table rows raw = c.flatSearch table rows raw := visit_read c table rows raw 30 0 0 15 0 [] 1

end Levine.RankThreePhysical
