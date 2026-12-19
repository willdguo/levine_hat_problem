import Levine.ChartWalshLanes
import Levine.ChartEdgeColumns

/-! Each block of a certificate is indexed by a single cut space.
Broadcasting a bit within each block lets one bitwise operation test
the same relation in all those spaces simultaneously. -/

namespace Levine.LocalDoubleCut.Polar.Batch

open ChartWalsh.Lanes

variable {w p : ℕ}

def lane (w j v : ℕ) := (v >>> (2^w*j)) % 2^(2^w)

theorem read_lane (w j v : ℕ) {b : ℕ} (hb : b < 2^w) :
    (lane w j v).testBit b = v.testBit (2^w*j+b) := by
  rw [lane, Nat.testBit_mod_two_pow, decide_eq_true hb, Bool.true_and, Nat.testBit_shiftRight,
    Nat.add_comm]

theorem read_tile {j x : ℕ} (hj : j < 2^p) (hx : x < 2^w) (v : ℕ) :
    (tile w v p).testBit (2^w*j+x) = v.testBit x := by
  have h : 2^w*j+x < 2^(w+p) := by
    rw [pow_add]
    exact (Nat.add_lt_add_left hx _).trans_le (by
      rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ hj)
  rw [tile_bit _ _ _ _ h, Nat.mul_add_mod, Nat.mod_eq_of_lt hx]

private def spread (w p v : ℕ) : ℕ → ℕ
  | 0 => v &&& tile w 1 p
  | n+1 =>
    let t := spread w p v n
    t ||| (t <<< (2^n))

private theorem read_spread (w p v n : ℕ) (hn : n ≤ w) {j x : ℕ}
    (hj : j < 2^p) (hx : x < 2^w) :
    (spread w p v n).testBit (2^w*j+x) =
      (decide (x < 2^n) && v.testBit (2^w*j)) := by
  induction n generalizing j x with
  | zero =>
    rw [spread, Nat.testBit_and, read_tile hj hx]
    rw [show (1:ℕ) = 2^0 by rfl, Nat.testBit_two_pow]
    cases x <;> simp
  | succ n ih =>
    have le : 2^n + 2^n ≤ 2^w := by
      rw [← Nat.mul_two, ← pow_succ]
      exact Nat.pow_le_pow_right (by decide) hn
    rw [spread, Nat.testBit_or, Nat.testBit_shiftLeft, ih (by omega) hj hx,
      pow_succ, Nat.mul_two]
    by_cases h : 2^n ≤ x
    · rw [show 2^w*j+x-2^n = 2^w*j+(x-2^n) by omega,
        ih (by omega) hj (lt_of_le_of_lt (Nat.sub_le x (2^n)) hx), decide_eq_true (by omega : 2^n ≤ 2^w*j+x),
        decide_eq_false (by omega : ¬ x < 2^n), Bool.true_and, Bool.false_and, Bool.false_or]
      simp only [show x-2^n < 2^n ↔ x < 2^n+2^n by omega]
    · rw [decide_eq_true (by omega : x < 2^n), decide_eq_true (by omega : x < 2^n+2^n),
        Bool.true_and]
      cases j with
      | zero => simp [h]
      | succ j =>
        rw [Nat.mul_succ,
          show 2^w*j+2^w+x-2^n = 2^w*j+(2^w+x-2^n) by omega,
          ih (by omega) (by omega : j < 2^p) (by omega : 2^w+x-2^n < 2^w),
          decide_eq_false (by omega : ¬ 2^w+x-2^n < 2^n), Bool.false_and, Bool.and_false,
          Bool.or_false]

def gate (w p v b : ℕ) := spread w p (v >>> b) w

theorem read_gate {j x b : ℕ} (hj : j < 2^p) (hx : x < 2^w) (hb : b < 2^w) (v : ℕ) :
    (gate w p v b).testBit (2^w*j+x) = (lane w j v).testBit b := by
  rw [gate, read_spread w p _ w le_rfl hj hx, decide_eq_true hx, Bool.true_and,
    Nat.testBit_shiftRight, read_lane _ _ _ hb, Nat.add_comm]

end Levine.LocalDoubleCut.Polar.Batch
