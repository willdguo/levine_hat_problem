import Levine.RankSevenLiftBatch.Sound

/-! A prefix of length three gives just eight possible stripes for each
syndrome. Put the choice outside the large integer computation so that
the kernel can share a stripe across all prefixes with the same address. -/
namespace Levine.RankSeven.LiftBatch
open ChartWalsh
open Fifteen (bias meter members ones address)

def column (bank : PriceBank) (cs : List ℕ) (s : Fin 16) (a b c : ℕ) :=
  let f := fun z => stripe bank cs s 4 128 (s.val+z)
  if a.testBit s.val then
    if b.testBit s.val then (if c.testBit s.val then f 112 else f 96)
    else (if c.testBit s.val then f 80 else f 64)
  else
    if b.testBit s.val then (if c.testBit s.val then f 48 else f 32)
    else (if c.testBit s.val then f 16 else f 0)

private theorem column_eq (bank : PriceBank) (cs : List ℕ) (s : Fin 16) (a b c : ℕ) :
    column bank cs s a b c = stripe bank cs s 4 128 (prefixCode s [a,b,c]) := by
  simp only [column, prefixCode, List.length_cons, List.length_nil]
  split_ifs <;> simp only [Nat.add_assoc] <;> rfl

def block (bank : PriceBank) (p : FourSubspaces.Index) (a b c : ℕ) : Bool :=
  let cs := choices p
  let xs := members p
  let mask := repeatWord cs meter 4
  let x := (xs.map (fun s => column bank cs s a b c)).sum +
    repeatWord cs ((meter-xs.length*bias)*ones) 4
  (flags x &&& mask) == mask

def planes (bank : PriceBank) (p : FourSubspaces.Index) : Bool :=
  let cs := choices p
  cs.all (fun c => cs.all (fun b => cs.all (fun a => block bank p a b c)))

theorem covered_of_planes (bank : PriceBank) (p : FourSubspaces.Index) (h : planes bank p = true) : covered bank p = true := by
  unfold planes at h
  change visit p (paid bank p) 7 [] = true
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun c hc => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun b hb => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun a ha => ?_)
  have paidBlock := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h c hc) b hb) a ha
  apply visit_of_good
  apply good_of_test
  simpa only [test, total, block, column_eq, List.length_cons, List.length_nil] using paidBlock

end Levine.RankSeven.LiftBatch
