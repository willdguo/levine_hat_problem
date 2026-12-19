import Levine.ChartWalshWide

/-! Each rank-r chart has sixteen classes, each of size 2^r. Put a
single class on the low address bits of a larger table, then permute the
addresses. A field can now represent the sum of any subset of the
chosen lifts. -/

namespace Levine.LocalDoubleCut.Grid

open ChartWalsh SevenProduct.Packed PhysicalCutMasks GraphicMinor
open GraphicMinor.Codes (Code xor unit fromNat)
open private run cell_val from Levine.LocalDoubleGrid

variable {r d : ℕ}

def Rotates (rot : List (Move (r+4))) : Prop :=
  ∀ i : Code (r+4), (perm rot i).val = i.val / 2^r + 16*(i.val % 2^r)

theorem repeat_digit (hr : r ≤ d) (t : ℕ) (i : Code d) :
    digit (Lanes.tile (5+r) t (d-r)) i.val = digit t (i.val % 2^r) := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [Lanes.digit_bit, Lanes.digit_bit]
  by_cases h : b < 32
  · have lim : 32*i.val+b < 2^(5+r+(d-r)) := by
      rw [show 5+r+(d-r) = 5+d by omega, pow_add]
      change 32*i.val+b < 32*2^d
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

def plane (rot : List (Move (r+4))) (ops : List (Move d)) (t : ℕ) (s : Label) :=
  run ops (Lanes.tile (5+r) (run rot t >>> (32*(2^r*s.val))) (d-r))

theorem plane_read {rot : List (Move (r+4))} (ok : Rotates rot)
    (hr : r ≤ d) (ops : List (Move d)) (t : ℕ) (s : Label) (i : Code d) :
    digit (plane rot ops t s) i.val = digit t (cell s (fromNat r (perm ops i).val)).val := by
  let u := fromNat r (perm ops i).val
  let j : Cells r := ⟨2^r*s.val+u.val, by
    rw [pow_add]
    exact (Nat.add_lt_add_left u.isLt _).trans_le
      (by rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ s.isLt)⟩
  have div : j.val / 2^r = s.val := by
    change (2^r*s.val+u.val) / 2^r = _
    rw [Nat.add_comm, Nat.add_mul_div_left _ _ (Nat.two_pow_pos _),
      Nat.div_eq_of_lt u.isLt,Nat.zero_add]
  have mod : j.val % 2^r = u.val := by
    change (2^r*s.val+u.val) % 2^r = _
    rw [Nat.mul_add_mod, Nat.mod_eq_of_lt u.isLt]
  rw [plane,run_any,repeat_digit hr,Lanes.right_digit]
  change digit (run rot t) j.val = _
  rw [run_any,ok,div,mod,cell_val]

end Levine.LocalDoubleCut.Grid
