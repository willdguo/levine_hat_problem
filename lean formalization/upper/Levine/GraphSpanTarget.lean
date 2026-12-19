import Levine.GraphSpanFlatGrow

/-! A price search may leave just a few possible cut spaces in a chart.
For each one, a second search reconstructs the incident vertex stars.
A terminal whose span misses the required mask cannot realize this case.
The low bits of the two spans are compared at exactly the chart width. -/
namespace Levine.GraphCutSpan.Kernel.Table

def onSpan (r target : Nat) (leaf : List Nat → Bool) (m : Nat) (xs : List Nat) :=
  m % (2^(2^(r+4))) != target % (2^(2^(r+4))) || leaf xs

variable {r : Nat} (t : Table r)

def targetSlot (allowed : Nat) (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.skipKnown allowed (fun m xs => withNat m (fun n => t.chart.stop terminal n xs))
      29 p.1 0 p.1 (Interval.grow 1 p.2.val) [p.1]

theorem run_of_target_segment (hd : r+4 ≤ 8) (allowed : Nat) (cert : (t.flats == allowed) = true)
    (terminal : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.targetSlot allowed terminal) 0 n) : t.run terminal = true := by
  rw [← beq_iff_eq.mp cert] at ok
  exact t.run_of_fast_segment hd terminal size good ok

end Levine.GraphCutSpan.Kernel.Table
