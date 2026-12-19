import Levine.ChartWalshMinimum
import Levine.ChartWalshPlane
import Levine.LocalDoubleGridBasis

/-! Treat a packed address as successive blocks of r bits, one per
basis normal. A list of block numbers selects the normals to add.
The proposed permutation must give this sum on every unit address. -/

namespace Levine.LocalDoubleCut.Grid

open ChartWalsh SevenProduct.Packed GraphicMinor PhysicalCutMasks
open GraphicMinor.Codes (Code xor unit fromNat)

open private cell_val from Levine.LocalDoubleGrid

variable {r d : ℕ}

def combine (r : ℕ) (x : Code d) : List ℕ → Code r
  | [] => fromNat r 0
  | j :: js => xor (fromNat r (x.val >>> (j*r))) (combine r x js)

private theorem rearrange (a b c e : Code r) :
    xor (xor a b) (xor c e) = xor (xor a c) (xor b e) := by
  apply Fin.ext
  change (a.val ^^^ b.val) ^^^ (c.val ^^^ e.val) =
    (a.val ^^^ c.val) ^^^ (b.val ^^^ e.val)
  simp only [Nat.xor_assoc]
  rw [← Nat.xor_assoc b.val, Nat.xor_comm b.val c.val, Nat.xor_assoc]

theorem combine_xor (r : ℕ) (x y : Code d) (js : List ℕ) :
    combine r (xor x y) js = xor (combine r x js) (combine r y js) := by
  induction js with
  | nil => apply Fin.ext; simp [combine, fromNat, Codes.xor]
  | cons j js ih =>
    rw [combine, slice_xor, ih, combine, combine, rearrange]

structure Route (d : ℕ) where
  blocks : List ℕ
  moves : List (Move d)

def Route.valid (r : ℕ) (p : Route d) :=
  (List.finRange d).all fun j =>
    fromNat r (perm p.moves (unit j)).val == combine r (unit j) p.blocks

theorem Route.read (p : Route d) (ok : p.valid r = true) (x : Code d) :
    fromNat r (perm p.moves x).val = combine r x p.blocks := by
  refine equal_of_unit (fun z : Code d => fromNat r (perm p.moves z).val)
    (fun z => combine r z p.blocks) ?_ (fun a b => combine_xor r a b _) ?_ x
  · intro a b
    dsimp only
    rw [perm_xor]
    simpa only [Nat.shiftRight_zero] using slice_xor r 0 (perm p.moves a) (perm p.moves b)
  · intro j
    exact beq_iff_eq.mp (List.all_eq_true.mp ok j (List.mem_finRange j))

def Route.readTable (rot : List (Move (r+4))) (p : Route d) (t : ℕ) (s : Label) :=
  if p.blocks.isEmpty then Lanes.tile 5 (digit t s.val) d else plane rot p.moves t s

def Route.good (r : ℕ) (p : Route d) := p.blocks.isEmpty || p.valid r

theorem Route.readTable_eq {rot : List (Move (r+4))} (ok : Rotates rot)
    (hr : r ≤ d) (p : Route d) (good : p.good r = true) (t : ℕ) (s : Label) (i : Code d) :
    digit (p.readTable rot t s) i.val = digit t (cell s (combine r i p.blocks)).val := by
  unfold readTable
  split
  · rename_i e
    have empty := List.isEmpty_iff.mp e
    have small : digit t s.val < wordBase := Nat.mod_lt _ (by decide)
    rw [Lanes.tile_digit _ _ _ i.isLt small, empty, combine]
    simp [cell_val, fromNat]
  · rename_i h
    have right : p.valid r = true := (Bool.or_eq_true_iff.mp good).resolve_left h
    rw [plane_read ok hr, p.read right]

end Levine.LocalDoubleCut.Grid
