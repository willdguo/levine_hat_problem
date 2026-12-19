import Levine.RankThreeSparseScan

/-! Evaluate the sparse price by traversing the generated cuts in order.
Each permutation step and carry is reduced to a number before reuse.
This keeps the proof of the existing orientation comparison unchanged. -/
namespace Levine.RankThreeSparse

open LowSigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open private allWords use subtotal from Levine.RankThreeSparseUniform
open private scanConstant entries from Levine.RankThreeSparseScan
open private balanced pairTables from Levine.LowSignedUniformArithmetic

private def force {α : Type} (n : ℕ) (k : ℕ → α) : α :=
  match n with | 0 => k 0 | t+1 => k (t+1)

private theorem force_eq {α : Type} (n : ℕ) (k : ℕ → α) : force n k = k n := by
  cases n <;> rfl

private def translate (x m : ℕ) : ℕ → ℕ
  | 0 => m
  | j+1 =>
    if h : j < 11 then
      if x.testBit j then force (translate x m j) (SpaceCensus.Packed.swap ⟨j,h⟩)
      else translate x m j
    else translate x m j

private theorem translate_eq (x : Code) (m j : ℕ) : translate x.val m j = shiftAux x m j := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [translate, shiftAux, force_eq, ih]

private def rotated (L : Layout) (bank : ℕ → Profile) (p : ℕ × ℕ) :=
  force (GradientSyndrome.key (L.negAt p.2)).val fun x =>
    force p.1 fun c => (bank c).table.map (fun y => translate x y 11)

private def add : Planes → Planes → ℕ → Planes
  | [], [], c => [c]
  | x :: xs, y :: ys, c =>
    force x fun a => force y fun b => force (a ^^^ b) fun s =>
      (s ^^^ c) :: force ((a &&& b) ||| (s &&& c)) (add xs ys)
  | _,_,_ => []

private theorem add_eq (a b : Planes) (c : ℕ) : add a b c = addPlanes a b c := by
  induction a generalizing b c with
  | nil => cases b <;> rfl
  | cons x xs ih => cases b <;> simp only [add, addPlanes, force_eq, ih]

private def pairs : List Planes → List Planes
  | a :: b :: xs =>
    let n := max a.length b.length
    add (pad a n) (pad b n) 0 :: pairs xs
  | xs => xs

private theorem pairs_eq : ∀ xs : List Planes, pairs xs = pairTables xs
  | [] => rfl
  | [_] => rfl
  | _ :: _ :: xs => by rw [pairs, pairTables, pairs_eq xs, add_eq, plus]

private def sumPairs : ℕ → List Planes → Planes
  | 0, xs => total xs
  | n+1, xs => sumPairs n (pairs xs)

private theorem sumPairs_eq (n : ℕ) (xs : List Planes) :
    sumPairs n xs = balanced n xs := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih => rw [sumPairs, pairs_eq, ih, balanced]

private def selected (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask : ℕ) :=
  sumPairs L.count ((tags.toList.zipIdx.filter (fun p => mask.testBit p.2)).map (rotated L bank))

private theorem selected_eq (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ)
    (mask : ℕ) (size : tags.size = 2^L.count) :
    selected L bank tags mask = subtotal L bank tags mask := by
  rw [selected, entries L tags size, List.filter_map, List.map_map, sumPairs_eq, subtotal]
  apply congrArg (balanced _)
  congr 1
  funext x
  simp only [Function.comp_apply, rotated, force_eq, Layout.rowTable]
  apply congrArg (fun f => List.map f (bank tags[x.val]!).table)
  funext m
  exact translate_eq (code (GradientSyndrome.key (L.negAt x.val))) m 11

def fast (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ) :=
  let price := scanConstant tags mask
  (tags.toList.all (fun c => decide (cap c < 15) && decide (c < 32768)) &&
    decide (price ≤ 6*2^L.count)) &&
    (((below (selected L bank tags mask) (6*2^L.count-price+1) ||| exception) &&&
      nativeMask) == nativeMask)

theorem fast_eq (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ)
    (size : tags.size = 2^L.count) : fast L bank tags mask exception = check L bank tags mask exception := by
  rw [← scan_eq _ _ _ _ _ size, fast, selected_eq _ _ _ _ size, scan]

end Levine.RankThreeSparse
