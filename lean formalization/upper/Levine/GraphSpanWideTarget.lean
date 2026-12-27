import Levine.GraphSpanTarget

/-! Use the full eleven-bit translation in the graph search when there are
more than eight address bits. The search still uses a precomputed table of
possible closed edge sets, checked once per target. -/
namespace Levine.GraphCutSpan.Kernel.Table

variable {r : Nat} (t : Table r)

def wideTargetSlot (allowed : Nat) (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.pruned allowed (fun m xs => withNat m (fun n => t.chart.stop terminal n xs))
      29 p.1 0 p.1 (Interval.grow 1 p.2.val) [p.1]

theorem run_of_wideTarget_segment (allowed : Nat) (cert : (t.flats == allowed) = true)
    (terminal : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.wideTargetSlot allowed terminal) 0 n) : t.run terminal = true := by
  rw [← beq_iff_eq.mp cert] at ok
  exact t.run_of_flat_segment terminal size good ok

end Levine.GraphCutSpan.Kernel.Table
