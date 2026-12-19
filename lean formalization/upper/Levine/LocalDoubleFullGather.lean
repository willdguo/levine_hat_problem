import Levine.ChartEdgeColumns

/-! Compress the high bits of a table of 32-bit fields. At stage j the
low j address bits are already contiguous. A stripe selects the part
to shift at the next stage. Only the marker bits are read. -/

namespace Levine.LocalDoubleCut.Full

open GraphicMinor.Codes (Code)
open ChartPackedColumns

private def address (x j : ℕ) := x + 31 * (x - x % 2^j)

private theorem next_address (x j : ℕ) :
    address x j = address x (j+1) + if x.testBit j then 31 * 2^j else 0 := by
  have split := @Nat.mod_pow_succ x 2 j
  have b := Nat.mod_le x (2^(j+1))
  have c := Nat.mod_le x (2^j)
  unfold address
  rw [Nat.testBit_eq_decide_div_mod_eq]
  by_cases h : x / 2^j % 2 = 1
  · simp [h] at split ⊢
    omega
  · have z : x / 2^j % 2 = 0 := by omega
    simp [z] at split ⊢
    omega

private theorem next_bit (x j : ℕ) : (address x (j+1)).testBit j = x.testBit j := by
  have h : address x (j+1) = 2^(j+1)*(32*(x / 2^(j+1))) + x % 2^(j+1) := by
    rw [Nat.mul_left_comm]
    have u := Nat.div_add_mod x (2^(j+1))
    unfold address
    omega
  rw [h,Nat.testBit_two_pow_mul_add _ (Nat.mod_lt x (Nat.two_pow_pos _)), if_pos (by omega),
    Nat.testBit_mod_two_pow,decide_eq_true (by omega : j < j+1),Bool.true_and]

private def gatherN (d u : ℕ) : ℕ → ℕ
  | 0 => u >>> 31
  | j+1 =>
    let v := gatherN d u j
    let s := stripe (5+d) j
    (v ^^^ (s &&& v)) ||| (s &&& (v >>> (31*2^j)))

private theorem read {d : ℕ} (u : ℕ) (x : Code d) (j : ℕ) (le : j ≤ d) :
    (gatherN d u j).testBit (address x.val j) = u.testBit (32*x.val+31) := by
  induction j with
  | zero =>
    rw [gatherN,Nat.testBit_shiftRight]
    congr 1
    simp [address]
    omega
  | succ j ih =>
    have lt : address x.val (j+1) < 2^(5+d) := by
      rw [pow_add]
      have hx := x.isLt
      change _ < 32 * 2^d
      unfold address
      omega
    rw [gatherN,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_and,Nat.testBit_and,
      stripe_bit (by omega : j < 5+d) lt,next_bit,Nat.testBit_shiftRight,
      ← ih (by omega),next_address x.val j]
    cases x.val.testBit j <;> simp [Nat.add_comm]

def gather (d u : ℕ) := gatherN d u d % 2^(2^d)

theorem gather_bit {d : ℕ} (u : ℕ) (x : Code d) :
    (gather d u).testBit x.val = u.testBit (32*x.val+31) := by
  rw [gather,Nat.testBit_mod_two_pow,decide_eq_true x.isLt,Bool.true_and,←read u x d le_rfl]
  simp [address,Nat.mod_eq_of_lt x.isLt]

end Levine.LocalDoubleCut.Full
