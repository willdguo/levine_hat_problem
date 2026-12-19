import Levine.GraphSpanFlatInterval
import Batteries.Tactic.OpenPrivate

/-! A star whose address is already in the current cut space contributes
no new cuts. For an independent star the translation only needs to visit
the address bits that can occur in this chart. -/
namespace Levine.GraphCutSpan.Kernel.Table

open Interval
open private hole available minStar from Levine.GraphSpanFlat

private theorem truncate_shift {x d : Nat} (hx : x < 2^d) (m j : Nat) (lo : d ≤ j) :
    shift x m j = shift x m d := by
  induction j with
  | zero => rw [show d = 0 by omega]
  | succ j ih =>
    by_cases h : d ≤ j
    · have zero := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx
        (Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) h))
      rw [shift, zero, if_neg (by decide), ih h]
    · rw [show d = j+1 by omega]

def extendAt (d m x : Nat) :=
  if m.testBit x then m else m ||| shift x m d

private theorem extendAt_eq {d m x : Nat} (small : d ≤ 8) (sm : Space d m) (hx : x < 2^d) :
    extendAt d m x = grow m x := by
  rw [extendAt]
  split
  · rename_i hit
    exact (includes m x).antisymm (lift small sm sm (fun _ h => h) hit)
  · rw [grow, truncate_shift hx m 11 (by omega)]

private theorem force_bool (n : Nat) (f : Nat → Bool) :
    withNat n f = f n := by cases n <;> rfl

variable {r : Nat} (t : Table r)

def skipKnown (allowed : Nat) (accept : Nat → List Nat → Bool) :
    Nat → Nat → Nat → Nat → Nat → List Nat → Bool
  | 0, _, _, _, m, stars => accept m stars
  | k+1, once, closed, lower, m, stars =>
    if closed = 32767 then accept m stars else
      let e := hole closed
      (available t closed e).all fun p =>
        if lower ≤ p.1 then
          withNat (closed ||| (once &&& p.1)) fun c =>
            if allowed.testBit c then
              withNat (once ^^^ p.1) fun o =>
                skipKnown allowed accept k o c (minStar c e p.1)
                  (extendAt (r+4) m p.2.val) (p.1 :: stars)
            else true
        else true

theorem skipKnown_eq (hd : r+4 ≤ 8) (allowed : Nat) (accept : Nat → List Nat → Bool)
    (k o c lower m : Nat) (stars : List Nat) (sm : Space (r+4) m) :
    t.skipKnown allowed accept k o c lower m stars =
      t.pruned allowed accept k o c lower m stars := by
  induction k generalizing o c lower m stars with
  | zero => rfl
  | succ k ih =>
    simp only [skipKnown, pruned, force_bool]
    split
    · rfl
    apply congrArg (List.all _)
    funext p
    rw [extendAt_eq hd sm p.2.isLt]
    rw [ih _ _ _ _ _ (space_grow hd sm p.2.isLt)]
    rfl

def fastSlot (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.skipKnown t.flats (fun m xs => withNat m (fun n => t.chart.stop terminal n xs))
      29 p.1 0 p.1 (grow 1 p.2.val) [p.1]

theorem fastSlot_eq (hd : r+4 ≤ 8) (terminal : Nat → List Nat → Bool) :
    t.fastSlot terminal = t.flatSlot terminal := by
  funext j
  rw [fastSlot, flatSlot]
  apply congrArg (fun f => Option.all f (t.bucket 0)[j]?)
  funext p
  exact t.skipKnown_eq hd t.flats (fun m xs => withNat m (fun n => t.chart.stop terminal n xs))
    29 p.1 0 p.1 (grow 1 p.2.val) [p.1] (space_grow hd (initial _) p.2.isLt)

theorem run_of_fast_segment (hd : r+4 ≤ 8) (terminal : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.fastSlot terminal) 0 n) : t.run terminal = true := by
  rw [t.fastSlot_eq hd] at ok
  exact t.run_of_flat_segment terminal size good ok

end Levine.GraphCutSpan.Kernel.Table
