import Levine.ChartWalshTotal

/-! Split a large Walsh table into pages. A permutation separates the
address bits into a page number and an index within that page. For each
requested sum of lifts, verify this decomposition on the coordinate
vectors. Linearity then gives it on every address. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages

open GraphicMinor LocalDoubleCut.Grid ChartWalsh ChartWalsh.Lanes SevenProduct.Packed
open GraphicMinor.Codes (Code unit xor fromNat)
open private cell_val from Levine.LocalDoubleGrid

variable {d e D b r : ℕ}

structure Layout (D d : ℕ) where
  moves : List (Move D)
  routes : List ℕ → Route d

def Layout.low (layout : Layout D d) (x : Code D) :=
  fromNat d (perm layout.moves x).val

def Layout.high (b : ℕ) (layout : Layout D d) (x : Code D) :=
  fromNat b ((perm layout.moves x).val >>> d)

def Layout.valid (r e b : ℕ) (layout : Layout D d) (q : Route D) :=
  let t := layout.routes q.blocks
  t.good e && (List.finRange D).all fun j =>
    let a := combine r (unit j) q.blocks
    fromNat e a.val == combine e (layout.low (unit j)) t.blocks &&
      fromNat (r-e) (a.val >>> e) == combine (r-e) (layout.high b (unit j)) t.blocks

private theorem eq_low {layout : Layout D d} {q : Route D}
    (ok : layout.valid r e b q = true) (x : Code D) :
    fromNat e (combine r x q.blocks).val =
      combine e (layout.low x) (layout.routes q.blocks).blocks := by
  apply equal_of_unit (fun z : Code D => fromNat e (combine r z q.blocks).val)
    (fun z => combine e (layout.low z) (layout.routes q.blocks).blocks)
  · intro i j
    rw [combine_xor]
    simpa only [Nat.shiftRight_zero] using slice_xor e 0 (combine r i q.blocks) (combine r j q.blocks)
  · intro i j
    have eq : layout.low (xor i j) = xor (layout.low i) (layout.low j) := by
      unfold Layout.low
      rw [perm_xor]
      simpa only [Nat.shiftRight_zero] using slice_xor d 0 (perm layout.moves i) (perm layout.moves j)
    rw [eq,combine_xor]
  · intro j
    have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 j (List.mem_finRange j)
    exact beq_iff_eq.mp (Bool.and_eq_true_iff.mp h).1

private theorem eq_high {layout : Layout D d} {q : Route D}
    (ok : layout.valid r e b q = true) (x : Code D) :
    fromNat (r-e) ((combine r x q.blocks).val >>> e) =
      combine (r-e) (layout.high b x) (layout.routes q.blocks).blocks := by
  apply equal_of_unit (fun z : Code D => fromNat (r-e) ((combine r z q.blocks).val >>> e))
    (fun z => combine (r-e) (layout.high b z) (layout.routes q.blocks).blocks)
  · intro i j
    rw [combine_xor, slice_xor]
  · intro i j
    have eq : layout.high b (xor i j) = xor (layout.high b i) (layout.high b j) := by
      rw [Layout.high,perm_xor,slice_xor]
      rfl
    rw [eq,combine_xor]
  · intro j
    have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 j (List.mem_finRange j)
    exact beq_iff_eq.mp (Bool.and_eq_true_iff.mp h).2

def page (e : ℕ) (h v : ℕ) :=
  (v >>> (32*(2^(e+4)*h))) % 2^(32*2^(e+4))

theorem page_read (e h v : ℕ) (x : Code (e+4)) :
    digit (page e h v) x.val = digit v (2^(e+4)*h+x.val) := by
  rw [page,digit_clip x.isLt,right_digit]

private theorem reassemble (er : e ≤ r) (s : Label) (a : Code r) :
    2^(e+4)*(fromNat (r-e) (a.val >>> e)).val +
      (cell s (fromNat e a.val)).val = (cell s a).val := by
  have h : a.val / 2^e < 2^(r-e) := by
    rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← pow_add, Nat.sub_add_cancel er]
    exact a.isLt
  rw [cell_val,cell_val,Nat.shiftRight_eq_div_pow]
  simp only [fromNat, Nat.mod_eq_of_lt h,pow_add]
  change 2^e*16*(a.val/2^e)+(s.val+16*(a.val%2^e)) = s.val+16*a.val
  rw [Nat.mul_comm (2^e) 16, Nat.mul_assoc]
  have eq := Nat.mod_add_div a.val (2^e)
  omega

def slice (r : ℕ) (rot : List (Move (e+4))) (layout : Layout D d)
    (y : Code b) (t : ℕ) (s : Label) (q : Route D) :=
  let u := layout.routes q.blocks
  u.readTable rot (page e (combine (r-e) y u.blocks).val t) s

theorem slice_read {rot : List (Move (e+4))} (ok : Rotates rot)
    (ed : e ≤ d) (er : e ≤ r) {layout : Layout D d} {q : Route D}
    (valid : layout.valid r e b q = true) (t : ℕ) (s : Label) (x : Code D) :
    digit (slice r rot layout (layout.high b x) t s q) (layout.low x).val =
      digit t (cell s (combine r x q.blocks)).val := by
  rw [slice,Route.readTable_eq ok ed _ (Bool.and_eq_true_iff.mp valid).1, page_read,
    ← eq_low valid x, ← eq_high valid x, reassemble er]

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
