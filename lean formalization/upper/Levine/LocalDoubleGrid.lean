import Levine.LocalDoubleSpectrumRoute

/-! Permute packed tables of first normals, second normals and their
sums into three parallel square matrices. A bit operation on the
addresses becomes a simultaneous permutation of all the data fields.
The address identities only have to be certified once per rank. -/
namespace Levine.LocalDoubleCut.Grid

open ChartWalsh SevenProduct.Packed PhysicalCutMasks GraphicMinor
open GraphicMinor.Codes (Code xor unit)

set_option maxHeartbeats 1100000

/-- If the first address bit is set, complement the second address bit. -/
abbrev Move (d : ℕ) := Fin d × Fin d

private def next {d : ℕ} (i : Code d) (m : Move d) :=
  if i.val.testBit m.1.val then xor i (unit m.2) else i

def perm {d : ℕ} (ms : List (Move d)) (i : Code d) :=
  ms.foldl next i

private def run {d : ℕ} (ms : List (Move d)) (t : ℕ) :=
  ms.foldr (fun m u => Lanes.blend d m.1.val u (Lanes.flip d m.2.val u)) t

private theorem run_read {d : ℕ} (hd : d ≤ 10) (ms : List (Move d)) (t : ℕ) (i : Code d) :
    digit (run ms t) i.val = digit t (perm ms i).val := by
  induction ms generalizing i with
  | nil => rfl
  | cons m ms ih =>
    change digit (Lanes.blend d m.1.val (run ms t) (Lanes.flip d m.2.val (run ms t))) i.val =
      digit t (perm ms (next i m)).val
    rw [Lanes.blend_digit m.1.isLt i.isLt, Lanes.flip_digit hd m.2, next]
    split <;> exact ih _

structure Layout (r : ℕ) where
  rotate : List (Move (r+4))
  transpose : List (Move (2*r))
  cross : List (Move (2*r))

variable {r : ℕ}

structure Correct (m : Layout r) : Prop where
  short : r+4 ≤ 10
  square : 2*r ≤ 10
  rotate : ∀ i : Code (r+4), (perm m.rotate i).val = i.val / 2^r + 16*(i.val % 2^r)
  transpose : ∀ i : Code (2*r), (perm m.transpose i).val % 2^r = i.val / 2^r
  cross : ∀ i : Code (2*r), (perm m.cross i).val % 2^r = i.val / 2^r ^^^ (i.val % 2^r)

abbrev Index (r : ℕ) := Code (2*r)

private theorem square (r : ℕ) : (2:ℕ)^(2*r) = 2^r * 2^r := by
  rw [two_mul,pow_add]

def row (i : Index r) : Code r :=
  ⟨i.val / 2^r, (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _)).mpr (i.isLt.trans_eq (square r))⟩

def col (i : Index r) : Code r :=
  ⟨i.val % 2^r, Nat.mod_lt _ (Nat.two_pow_pos _)⟩

def pair (x y : Code r) : Index r :=
  ⟨2^r*x.val+y.val, by
    rw [square]
    exact (Nat.add_lt_add_left y.isLt _).trans_le
      (by rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ x.isLt)⟩

theorem row_pair (x y : Code r) : row (pair x y) = x := by
  apply Fin.ext
  change (2^r*x.val+y.val)/2^r = x.val
  rw [Nat.add_comm, Nat.add_mul_div_left _ _ (Nat.two_pow_pos _), Nat.div_eq_of_lt y.isLt,
    Nat.zero_add]

theorem col_pair (x y : Code r) : col (pair x y) = y := by
  apply Fin.ext
  change (2^r*x.val+y.val)%2^r = y.val
  rw [Nat.mul_add_mod, Nat.mod_eq_of_lt y.isLt]

abbrev Label := Code 4

def cell (s : Label) (x : Code r) : Cells r := SingleCutMasks.normalIndex s x

private theorem cell_val (s : Label) (x : Code r) :
    (cell s x).val = s.val + 16*x.val := by
  apply Nat.mod_eq_of_lt
  rw [pow_add]
  have h := x.isLt
  have k : s.val < 16 := s.isLt
  omega

theorem xor_cell (s u : Label) (x y : Code r) :
    xor (cell s x) (cell u y) = cell (xor s u) (xor x y) := by
  apply Fin.ext
  change (cell s x).val ^^^ (cell u y).val = _
  rw [cell_val,cell_val,cell_val,Nat.add_comm s.val,Nat.add_comm u.val,
    Nat.add_comm (xor s u).val]
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_xor, Nat.testBit_two_pow_mul_add _ s.isLt,
    Nat.testBit_two_pow_mul_add _ u.isLt, Nat.testBit_two_pow_mul_add _ (xor s u).isLt]
  split <;> exact (Nat.testBit_xor _ _ _).symm

private theorem repeated (t : ℕ) (i : Index r) :
    digit (Lanes.tile (5+r) t r) i.val = digit t (i.val % 2^r) := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [Lanes.digit_bit, Lanes.digit_bit]
  by_cases h : b < 32
  · have lim : 32*i.val+b < 2^(5+r+r) := by
      rw [Nat.add_assoc, ← two_mul, pow_add]
      change 32*i.val+b < 32*2^(2*r)
      have hi := i.isLt
      omega
    have rem : (32*i.val+b) % 2^(5+r) = 32*(i.val%2^r)+b := by
      have decomp :
          32*i.val+b = 32*2^r*(i.val/2^r) + (32*(i.val%2^r)+b) := by
        rw [Nat.mul_assoc 32 (2^r)]
        have eq := Nat.div_add_mod i.val (2^r)
        omega
      have small := Nat.mod_lt i.val (Nat.two_pow_pos r)
      rw [pow_add, decomp]
      change (32*2^r*(i.val/2^r) + _) % (32*2^r) = _
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega : 32*(i.val%2^r)+b < 32*2^r)]
    rw [Lanes.tile_bit _ _ _ _ lim,rem]
  · simp [h]

private def slab (m : Layout r) (t : ℕ) (s : Label) :=
  Lanes.tile (5+r) (run m.rotate t >>> (32*(2^r*s.val))) r

private theorem read_slab {m : Layout r} (hm : Correct m) (t : ℕ) (s : Label) (i : Index r) :
    digit (slab m t s) i.val = digit t (cell s (col i)).val := by
  let j : Cells r := ⟨2^r*s.val+(col i).val, by
    rw [pow_add]
    exact (Nat.add_lt_add_left (col i).isLt _).trans_le
      (by rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ s.isLt)⟩
  have div : j.val / 2^r = s.val := by
    change (2^r*s.val+(col i).val) / 2^r = _
    rw [Nat.add_comm, Nat.add_mul_div_left _ _ (Nat.two_pow_pos _),
      Nat.div_eq_of_lt (col i).isLt,Nat.zero_add]
  have mod : j.val % 2^r = (col i).val := by
    change (2^r*s.val+(col i).val) % 2^r = _
    rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (col i).isLt]
  rw [slab,repeated,Lanes.right_digit]
  change digit (run m.rotate t) j.val = _
  rw [run_read hm.short, hm.rotate, div, mod, cell_val]

def first (m : Layout r) (t : ℕ) (s : Label) :=
  run m.transpose (slab m t s)

def second (m : Layout r) (t : ℕ) (u : Label) := slab m t u

def third (m : Layout r) (t : ℕ) (s u : Label) := run m.cross (slab m t (xor s u))

theorem first_read {m : Layout r} (hm : Correct m) (t : ℕ) (s : Label) (i : Index r) :
    digit (first m t s) i.val = digit t (cell s (row i)).val := by
  rw [first,run_read hm.square,read_slab hm,
    show col (perm m.transpose i) = row i from Fin.ext (hm.transpose i)]

theorem second_read {m : Layout r} (hm : Correct m) (t : ℕ) (u : Label) (i : Index r) :
    digit (second m t u) i.val = digit t (cell u (col i)).val :=
  read_slab hm t u i

theorem third_read {m : Layout r} (hm : Correct m) (t : ℕ) (s u : Label) (i : Index r) :
    digit (third m t s u) i.val =
      digit t (xor (cell s (row i)) (cell u (col i))).val := by
  rw [third,run_read hm.square,read_slab hm,xor_cell,
    show col (perm m.cross i) = xor (row i) (col i) from Fin.ext (hm.cross i)]

end Levine.LocalDoubleCut.Grid
