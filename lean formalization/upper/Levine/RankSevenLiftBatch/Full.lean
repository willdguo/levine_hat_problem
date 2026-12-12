import Levine.RankSevenLiftBatch.Sound

/-! For a four-dimensional image use the first four bits of each lift
to choose a table entry. If the prefix test is inconclusive, the same
address chooses a block containing all 4,096 continuations. -/
namespace Levine.RankSeven.LiftBatch
open ChartWalsh
open Fifteen (bias meter members ones address)

private def pick (s : Fin 16) (a b c d : ℕ) (f : ℕ → ℕ) : ℕ :=
  if a.testBit s.val then
    if b.testBit s.val then
      if c.testBit s.val then (if d.testBit s.val then f 240 else f 224)
      else (if d.testBit s.val then f 208 else f 192)
    else
      if c.testBit s.val then (if d.testBit s.val then f 176 else f 160)
      else (if d.testBit s.val then f 144 else f 128)
  else
    if b.testBit s.val then
      if c.testBit s.val then (if d.testBit s.val then f 112 else f 96)
      else (if d.testBit s.val then f 80 else f 64)
    else
      if c.testBit s.val then (if d.testBit s.val then f 48 else f 32)
      else (if d.testBit s.val then f 16 else f 0)

private theorem pick_eq (s : Fin 16) (a b c d : ℕ) (f : ℕ → ℕ) :
    pick s a b c d (fun t => f (s.val+t)) = f (prefixCode s [a,b,c,d]) := by
  simp only [pick, prefixCode, List.length_cons, List.length_nil]
  split_ifs <;> simp only [Nat.add_assoc] <;> rfl

private def choose (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (a b c d : ℕ) :=
  let cs := choices p
  let xs := members p
  let mask := repeatWord cs meter n
  let x := (xs.map (fun s => pick s a b c d (fun t => stripe bank cs s n 256 (s.val+t)))).sum +
    repeatWord cs ((meter-xs.length*bias)*ones) n
  (flags x &&& mask) == mask

private theorem choose_ok (bank : PriceBank) (p : FourSubspaces.Index) (n a b c d : ℕ)
    (ok : choose bank p n a b c d = true) :
    visit p (paid bank p) n [a,b,c,d] = true := by
  apply visit_of_good
  apply good_of_test
  simpa only [choose, pick_eq, test, total, List.length_cons, List.length_nil] using ok

def part (bank : PriceBank) (p : FourSubspaces.Index) (d c : ℕ) : Bool :=
  let cs := choices p
  cs.all fun b => cs.all fun a => choose bank p 0 a b c d || choose bank p 3 a b c d

def slice (bank : PriceBank) (p : FourSubspaces.Index) (d : ℕ) : Bool :=
  (choices p).all (part bank p d)

theorem covered_of_slices (bank : PriceBank) (p : FourSubspaces.Index)
    (h : ∀ d ∈ choices p, slice bank p d = true) : covered bank p = true := by
  change visit p (paid bank p) 7 [] = true
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun d hd => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun c hc => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun b hb => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun a ha => ?_)
  have done := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (h d hd) c hc) b hb) a ha
  rcases Bool.or_eq_true_iff.mp done with early | late
  · rw [visit, Bool.or_eq_true]
    exact .inl (choose_ok bank p 0 a b c d early)
  · exact choose_ok bank p 3 a b c d late

end Levine.RankSeven.LiftBatch
