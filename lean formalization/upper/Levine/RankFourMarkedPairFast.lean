import Levine.RankFourMarkedFast

/-! Optional paired pass for exactly two marked prices. -/
namespace Levine.RankFourMarked.Fast

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks RankSeven.BitScores
open private lookupCost from Levine.RankFiveMass
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def forcePair (n : ℕ) (f : ℕ → ℤ × ℤ) : ℤ × ℤ :=
  match n with
  | 0 => f 0
  | k+1 => f (k+1)

private theorem forcePair_eq (n : ℕ) (f : ℕ → ℤ × ℤ) : forcePair n f = f n := by
  cases n <;> rfl

private def fromRecord (a : Fin 16) (z : ℕ) : ℤ :=
  threshold a - (5 : ℤ) * (((z >>> 15) + MarkedCutPrice.extra a (z % 32768) : ℕ) : ℤ)

private theorem fromRecord_eq (a : Fin 16) (c : ℕ) :
    fromRecord a (MarkedCutTable.record c) = quickDigit a c := by
  unfold quickDigit fromRecord
  generalize MarkedCutTable.record c = z
  cases z <;> rfl

private def pairContribution (k : ℕ) (a b : Fin 16) (x : Cells 4) : ℤ × ℤ :=
  forcePair (MarkedCutTable.record (cachedField (r:=4) k x)) fun z =>
    (fromRecord a z * SingleCutMatrix4.matrix x,
      fromRecord b z * SingleCutMatrix4.matrix x)

private def pairSum (k : ℕ) (a b : Fin 16) : List (Cells 4) → ℤ × ℤ
  | [] => (0,0)
  | x::xs => match pairContribution k a b x, pairSum k a b xs with
    | (p,q),(u,v) => (p+u,q+v)

private theorem pairSum_eq (k : ℕ) (a b : Fin 16) (xs : List (Cells 4)) :
    pairSum k a b xs =
      ((xs.map (fun x => quickDigit a (cachedField (r:=4) k x) * SingleCutMatrix4.matrix x)).sum,
       (xs.map (fun x => quickDigit b (cachedField (r:=4) k x) * SingleCutMatrix4.matrix x)).sum) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [pairSum, pairContribution, forcePair_eq, fromRecord_eq, ih,
      List.map_cons, List.sum_cons]

private def both (k : ℕ) (a b : Fin 16) : ℕ :=
  match pairSum k a b (List.finRange 256) with
  | (p,q) =>
    let base := (SevenProduct.Packed.ones 256 : ℤ) * (SevenProduct.Packed.marker : ℤ)
    (base+p).toNat ||| (base+q).toNat

private theorem both_eq (k : ℕ) (a b : Fin 16) : both k a b = quickBudgets k [a,b] := by
  rw [both, pairSum_eq]
  simp only [quickBudgets, budget, List.map_cons, List.map_nil, List.foldr_cons, List.foldr_nil, List.finRange, List.map_ofFn, Nat.or_zero]
  rfl

def pairBudgets (k : ℕ) (as : List (Fin 16)) : ℕ :=
  match as with
  | [a,b] => both k a b
  | _ => quickBudgets k as

private theorem pairBudgets_eq (k : ℕ) (as : List (Fin 16)) :
    pairBudgets k as = quickBudgets k as := by
  unfold pairBudgets
  split <;> simp only [both_eq]

def pairAccept (k : ℕ) := !RankFourMarked.selected k ||
  (decide (54 ≤ lookupCost (Archive.basis 4 k) 0) &&
    ((pairBudgets k (RankFourMarked.marks k) &&& RankFourMarked.needed) ==
      RankFourMarked.needed))

theorem pairAccept_eq : pairAccept = RankFourMarked.test := by
  rw [← accept_eq]
  funext k
  simp only [pairAccept, accept, pairBudgets_eq]

end Levine.RankFourMarked.Fast
